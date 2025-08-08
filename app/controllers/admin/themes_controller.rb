class Admin::ThemesController < ApplicationController
  before_action :set_theme, only: [:show, :edit, :update, :destroy]
  before_action :authenticate_user!
  before_action :admin?
  layout "admin"
  def index
    @themes = Theme.all.order(:name)
  end

  def show
    @theme = Theme.find(params[:id])
    @themePages = @theme.pages
  end

  def reorder_pages
    @theme = Theme.find(params[:id])
    positions = params[:positions]

    begin
      # Get the current pages hash
      theme_pages = @theme.pages || {}

      positions.each do |position_data|
        theme_page_id = position_data[:theme_page_id].to_s
        new_position = position_data[:position].to_s
        page_name = position_data[:name]

        # Find the page by theme_page_id and update its position
        theme_pages.each do |name, page_data|
          if page_data['theme_page_id'].to_s == theme_page_id
            page_data['position'] = new_position
            break
          end
        end
      end

      # Update the theme with the new pages data
      @theme.pages = theme_pages
      @theme.save!

      render json: {
        success: true,
        message: 'Pages reordered successfully',
        updated_positions: positions
      }

    rescue => e
      Rails.logger.error "Error reordering theme pages: #{e.message}"
      render json: {
        success: false,
        message: 'Failed to reorder pages',
        error: e.message
      }, status: 422
    end
  end

  def new
    @theme = Theme.new
  end

  def create
    process_pages_attributes if params[:theme][:pages_attributes]
    @theme = Theme.new(theme_params)
    @theme.pages = params[:theme][:pages] || default_pages

    if @theme.save
      redirect_to admin_themes_show_path(@theme), notice: 'Theme was successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if params[:theme][:pages_attributes]
      process_pages_attributes
      # Update pages directly on the model
      @theme.pages = params[:theme][:pages]
    end

    if @theme.update(theme_params.except(:pages))
      redirect_to admin_themes_show_path(@theme), notice: 'Theme was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @theme.destroy
    redirect_to admin_themes_path, notice: 'Theme was successfully deleted.'
  end

  private

  def set_theme
    @theme = Theme.find(params[:id])
  end

  def default_pages
    {
      "Home" => {
        "theme_page_id" => Time.now.to_i,
        "slug" => "home",
        "package_type" => "Bespoke",
        "position" => "1",
        "components" => []
      },
      "About Us" => {
        "theme_page_id" => (Time.now.to_i + 1),
        "slug" => "about-us",
        "package_type" => "Bespoke",
        "position" => "2",
        "components" => []
      },
      "Services" => {
        "theme_page_id" => (Time.now.to_i + 2),
        "slug" => "services",
        "package_type" => "Bespoke",
        "position" => "3",
        "components" => []
      },
      "Contact Us" => {
        "theme_page_id" => (Time.now.to_i + 3),
        "slug" => "contact-us",
        "package_type" => "Bespoke",
        "position" => "4",
        "components" => []
      }
    }
  end

  def theme_params
    params.require(:theme).permit(:name, :description, :image_url)
  end

  def process_pages_attributes
    return unless params[:theme][:pages_attributes]

    pages_hash = {}
    params[:theme][:pages_attributes].each do |index, page_attrs|
      next if page_attrs[:name].blank?

      page_name = page_attrs[:name]
      pages_hash[page_name] = {
        "theme_page_id" => page_attrs[:theme_page_id] || Time.now.to_i,
        "slug" => page_attrs[:slug],
        "package_type" => page_attrs[:package_type],
        "position" => page_attrs[:position],
        "components" => []
      }
    end

    # Convert the hash to JSON and set it directly in params
    params[:theme][:pages] = pages_hash
    params[:theme].delete(:pages_attributes)
  end
end