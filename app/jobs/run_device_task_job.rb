class RunDeviceTaskJob < ApplicationJob
  def perform(task)
    task.update!(status: "running", started_at: Time.current)
    device = task.device
    setting = device.device_setting

    result =
      if setting
        DeviceTasker.run(device: device.profile, task: task.task_type, reference: task.id,
                         connection: connection(device, setting))
      else
        { status: :failed, result: {}, errors: [ { message: "Не заданы настройки подключения" } ] }
      end

    ok = result[:status] == :success
    DeviceTask.transaction do
      save_ports(device, result[:result][:subscribers]) if ok
      task.create_device_task_result!(status: ok, parsing: result[:result],
                                      error: result[:errors].map { _1[:message] }.join("; ").presence)
      task.update!(status: ok ? "success" : "failed", finished_at: Time.current)
    end
    notify(task, device)
  rescue => e
    task.update!(status: "failed", finished_at: Time.current)
    notify(task, device)
    raise e
  end

  private

  def connection(device, setting)
    proxy = setting.proxy_profile
    {
      host: setting.host, username: setting.username, password: setting.password,
      protocol: device.device_protocol&.name&.to_sym,
      proxy: proxy&.enabled? ? { type: proxy.proxy_type.to_sym, host: proxy.host, port: proxy.port,
                                 username: proxy.username, password: proxy.password } : nil
    }.compact
  end

  def save_ports(device, subscribers)
    subscribers.each do |s|
      device.device_ports.find_or_initialize_by(lineid: s[:line]).update!(number: s[:number], extra: s[:state])
    end
  end

  def notify(task, device)
    ok = task.status == "success"
    Turbo::StreamsChannel.broadcast_append_to(task.user, target: "toasts", partial: "shared/toast",
      locals: { type: ok ? "success" : "error", message: "Задача №#{task.id} #{ok ? 'выполнена' : 'завершилась ошибкой'}" })
    Turbo::StreamsChannel.broadcast_replace_to(task.user, target: "device_#{device.id}_data",
      partial: "devices/data", locals: { device: })
  end
end
