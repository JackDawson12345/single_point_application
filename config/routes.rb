Rails.application.routes.draw do
  devise_for :users
  get "up" => "rails/health#show", as: :rails_health_check

  # Frontend Routes
  root "frontend#index"
  get '/about', to: 'frontend#about', as: 'about'
  get '/contact', to: 'frontend#contact', as: 'contact'
  get '/themes', to: 'frontend#themes', as: 'themes'

  namespace :admin do
    # Dashboard
    get "/", to: "dashboard#index", as: "dashboard"

    # Components
    get "/components", to: 'components#index', as: 'components'
    get "/components/new", to: 'components#new', as: 'components_new'
    get "/components/:id", to: 'components#show', as: 'components_show'
    get "/components/:id/edit", to: 'components#edit', as: 'components_edit'
    post "/components", to: 'components#create'
    patch "/components/:id", to: 'components#update'
    put "/components/:id", to: 'components#update'
    delete "/components/:id", to: 'components#destroy'

    # Themes
    get "/themes", to: 'themes#index', as: 'themes'
    get "/themes/new", to: 'themes#new', as: 'themes_new'
    get "/themes/:id", to: 'themes#show', as: 'themes_show'
    get "/themes/:id/edit", to: 'themes#edit', as: 'themes_edit'
    post "/themes", to: 'themes#create'
    patch "/themes/:id", to: 'themes#update'
    put "/themes/:id", to: 'themes#update'
    delete "/themes/:id", to: 'themes#destroy'
    patch "/themes/:id/reorder_pages", to: 'themes#reorder_pages'

    # Theme Pages
    get 'themes/:id/theme-page/new', to: 'theme_pages#new', as: 'theme_pages_new'
    post 'themes/:id/theme-page/save', to: 'theme_pages#save', as: 'theme_pages_save'
    get 'themes/:id/theme-page/:theme_page_id/show', to: 'theme_pages#show', as: 'theme_pages_show'
    get 'themes/:id/theme-page/:theme_page_id/preview', to: 'theme_pages#preview', as: 'theme_pages_preview'
    patch "themes/:id/theme-page/:theme_page_id/add", to: 'theme_pages#add_component', as: 'theme_pages_add_component'
    delete "/themes/:id/theme-pages/:theme_page_id/remove", to: 'theme_pages#remove_component', as: 'theme_pages_remove_component'
    patch "/themes/:id/theme-pages/:theme_page_id/reorder_components", to: 'theme_pages#reorder_components', as: 'theme_pages_reorder_components'
  end

  # Manage Routes
  namespace :manage do
    get "website_builder/index"
    get "/", to: "dashboard#index", as: "dashboard"

    # Websites
    get "/website", to: 'website_builder#index', as: 'website'
    get "/website/new", to: 'websites#new', as: 'websites_new'
    get "/website/settings", to: 'websites#settings', as: 'website_settings'
    post "/website/settings_save", to: 'websites#settings_save', as: 'website_settings_save'
    get "/website/preview/:page_slug", to: 'websites#preview', as: 'website_preview'
    get "/website/preview/services/:service_slug", to: 'websites#preview', as: 'website_preview_services'
    get "website/preview", to: redirect('manage/website/preview/home')
    post "/website", to: 'websites#create'
    patch "/website/:id", to: 'websites#update'
    put "/website/:id", to: 'websites#update'

    # Website Editor
    get '/website/editor/:page_slug', to: 'website_builder#editor', as: 'website_editor'
    get "/website/editor", to: redirect('manage/website/editor/home')
  end
end
