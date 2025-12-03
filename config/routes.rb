Rails.application.routes.draw do
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)
  devise_for :users

  root "pages#home"
  get "about", to: "pages#about"
  get "contact", to: "pages#contact"

  resources :products, only: [ :index, :show ]
  resources :categories, only: [ :show ]

  resource :cart, only: [ :show ]
  resources :cart_items, only: [ :create, :update, :destroy ]

  get "checkout", to: "checkout#show"
  post "checkout", to: "checkout#create"
  get "checkout/success", to: "checkout#success"

  get "account", to: "accounts#show"
  resources :orders, only: [ :show ]
end
