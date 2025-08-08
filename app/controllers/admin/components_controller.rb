class Admin::ComponentsController < ApplicationController
  before_action :set_component, only: [:show, :edit, :update, :destroy]
  before_action :authenticate_user!
  before_action :admin?
  layout 'admin'

  def index
    @components = Component.all.order(created_at: :desc)
  end

  def show
  end

  def new
    @component = Component.new
  end

  def edit
  end

  def create
    @component = Component.new(component_params)

    if @component.save
      redirect_to admin_components_show_path(@component), notice: 'Component was successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @component.update(component_params)
      redirect_to admin_components_show_path(@component), notice: 'Component was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @component.destroy
    redirect_to admin_components_path, notice: 'Component was successfully deleted.'
  end

  private

  def set_component
    @component = Component.find(params[:id])
  end

  def component_params
    params.require(:component).permit(:name, :component_type, :global, :html_content, :css_content, :js_content, :editable_fields, :field_types, :template_patterns)
  end
end