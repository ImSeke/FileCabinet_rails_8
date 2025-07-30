Rails.application.routes.draw do
  devise_for :users
  get "welcome/index"

  resources :docs
  
  authenticated :user do
    root "docs#index", as: :authenticated_root
  end

  get "up" => "rails/health#show", as: :rails_health_check
  root "welcome#index"
end
