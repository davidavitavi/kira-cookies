Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  resource :session
  resources :passwords, param: :token

  root "products#index"
  resources :products, only: [:index, :show]
  resource :cart, only: :show
  resources :cart_items, only: [:create, :update, :destroy]

  resources :orders, only: [:new, :create, :show], param: :token do
    resource :payment, only: :update
  end

  namespace :admin do
    root "orders#index"
    resources :orders, only: [:index, :show, :update]
    resources :products, only: [:index, :new, :create, :edit, :update]
  end
end