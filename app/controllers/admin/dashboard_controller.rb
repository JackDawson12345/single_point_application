class Admin::DashboardController < ApplicationController
  before_action :authenticate_user!
  before_action :admin?
  layout "admin"
  def index
  end
end
