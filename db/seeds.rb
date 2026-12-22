password = ENV.fetch("ADMIN_PASSWORD", "changeme123")
User.find_or_create_by!(email_address: "admin@example.com") { _1.assign_attributes(password:, admin: true) }

iad = DeviceType.find_or_create_by!(name: "iad") { _1.description = "Integrated Access Device" }
model = DeviceModel.find_or_create_by!(name: "eltex_tau72ip") { _1.assign_attributes(vendor: "Eltex", device_type: iad) }
telnet = DeviceProtocol.find_or_create_by!(name: "telnet")
device = Device.find_or_create_by!(identifier: "eltex_tau72ip") do |d|
  d.assign_attributes(name: "eltex_tau72ip", device_type: iad, device_model: model, device_protocol: telnet)
end
DeviceSetting.find_or_create_by!(device:) do |s|
  s.assign_attributes(host: ENV.fetch("TAU_HOST", "192.168.1.2"),
                      username: ENV.fetch("TAU_USER", "admin"), password: ENV.fetch("TAU_PASSWORD", "password"))
end
