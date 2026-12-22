# Файлы задач загружает сам device_tasker, не Zeitwerk
Rails.autoloaders.main.ignore(Rails.root.join("app/device_tasks"))
