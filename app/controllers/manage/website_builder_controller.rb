class Manage::WebsiteBuilderController < ApplicationController
  before_action :authenticate_user!
  layout 'manage', except: [:editor]
  def index
    @website = current_user.website
  end

  def editor
    @user = current_user
    website = @user.website
    @theme = website.theme
    page_slug = params[:page_slug]
    @page = website.pages.find { |key, value| value["slug"] == page_slug }&.last
    @components= []

    @page["components"].each do |component|
      component_record = Component.find(component["component_id"])
      @components << component_record
    end

  end
end
