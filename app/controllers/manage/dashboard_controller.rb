class Manage::DashboardController < ApplicationController
  before_action :authenticate_user!
  before_action :manage?
  layout 'manage'
  def index
  end
end
