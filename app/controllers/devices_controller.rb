class DevicesController < ApplicationController
  def index
    @devices = Device.includes(:device_type, :device_model).order(:name)
  end

  def show
    @device = Device.find(params[:id])
  end
end
