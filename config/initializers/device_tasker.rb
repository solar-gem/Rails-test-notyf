Rails.application.config.after_initialize do
  DeviceTasker.configure do |c|
    c.task_paths << Rails.root.join("app/device_tasks").to_s
    c.logger = Rails.logger
  end
end
