class TasksController < ApplicationController
  def create
    device = Device.find(params[:device_id])
    task = device.device_tasks.new(task_type: params[:task_type], user: Current.user, ip_user: request.remote_ip)

    if task.save
      RunDeviceTaskJob.perform_later(task)
      type, message = "success", "Задача №#{task.id} создана"
    else
      type, message = "error", task.errors.full_messages.to_sentence
    end

    respond_to do |format|
      format.turbo_stream { render turbo_stream: turbo_stream.append("toasts", partial: "shared/toast", locals: { type:, message: }) }
      format.html { redirect_to device, flash: { (type == "success" ? :notice : :alert) => message } }
    end
  end
end
