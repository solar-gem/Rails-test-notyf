class DeviceSetting < ApplicationRecord
  belongs_to :device
  belongs_to :proxy_profile, optional: true
end
