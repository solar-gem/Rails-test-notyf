class Device < ApplicationRecord
  belongs_to :device_type
  belongs_to :device_model, optional: true
  belongs_to :device_protocol, optional: true
  belongs_to :city, optional: true
  belongs_to :station, optional: true
  has_one :device_setting
  has_many :device_ports
  has_many :device_tasks

  # Имя профиля device_bridge = имя модели
  def profile = device_model&.name
end
