class DeviceTask < ApplicationRecord
  TYPES = { "scan_sip_subscribers" => "Сканировать SIP-абонентов" }.freeze

  belongs_to :device
  belongs_to :user
  has_one :device_task_result
  validates :task_type, inclusion: { in: TYPES.keys }
end
