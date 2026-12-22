class CatalogController < ApplicationController
  KINDS = {
    "device_types" => [ "Типы оборудования", DeviceType, %w[name description] ],
    "device_models" => [ "Модели", DeviceModel, %w[name vendor description] ],
    "device_protocols" => [ "Протоколы", DeviceProtocol, %w[name description] ],
    "proxy_profiles" => [ "Прокси-профили", ProxyProfile, %w[name proxy_type host port enabled] ],
    "device_tasks" => [ "Задачи", DeviceTask, %w[id device_id task_type status created_at] ],
    "device_batch_tasks" => [ "Пакетные задачи", DeviceBatchTask, %w[name task_type status completed_count total_count] ],
    "cities" => [ "Города", City, %w[name country_code area_code] ],
    "stations" => [ "Станции", Station, %w[name identifier equipment] ],
    "users" => [ "Пользователи", User, %w[email_address admin description] ]
  }.freeze

  def index
    return head :forbidden if params[:kind] == "users" && !Current.user.admin?

    @title, model, @columns = KINDS.fetch(params[:kind]) { raise ActiveRecord::RecordNotFound }
    @model = model
    @records = model.order(id: :desc).limit(200)
  end
end
