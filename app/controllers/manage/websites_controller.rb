class Manage::WebsitesController < ApplicationController
  before_action :authenticate_user!
  before_action :manage?
  layout 'manage', except: [:preview]
  # GET /websites/new
  def new
    if current_user.website
      redirect_to manage_website_path
    end

    @website = Website.new
    @users = User.all
    @themes = Theme.all
  end


  # POST /websites
  def create
    @website = Website.new(website_params)
    theme = Theme.find(@website.theme_id)
    themePages = theme.pages

    @website.pages = themePages
    @website.published = false

    if @website.save
      redirect_to manage_website_path, notice: 'Website was successfully created.'
    else
      @users = User.all
      @themes = Theme.all
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /websites/1
  def update
    if @website.update(website_params)
      redirect_to manage_website_path, notice: 'Website was successfully updated.'
    else
      @users = User.all
      @themes = Theme.all
      render :edit, status: :unprocessable_entity
    end
  end

  def preview

    @user = current_user
    @theme = @user.website.theme
    if params[:service_slug].present?
      @theme_page = ThemePage.where(theme_id: @theme.id, page_type: 'Inner Service Page').first
      @service = WebsiteService.find_by_slug(params[:service_slug])
    else
      @theme_page = @user.website.pages.find { |key, value| value["slug"] == params[:page_slug] }&.last
    end

    @components= []

    @theme_page["components"].each do |component|
      component_record = Component.find(component["component_id"])
      @components << component_record
    end

  end

  def settings
    @user = current_user
    @website = @user.website
    @domain_name = @user.account_setup.domain_name
  end

  def settings_save
    @user = current_user
    @website = @user.website
    @website.name = params[:name]
    @website.save
    redirect_to manage_website_settings_path, notice: 'Website Settings was successfully updated.'

  end

  private

  def set_website
    @website = Website.find(params[:id])
  end

  def website_params
    params.require(:website).permit(:user_id, :theme_id, :domain_name, :name, :description, :pages, :customisations, :services, :blogs, :products, :published)
  end
end