Rails.application.routes.draw do
  devise_for :users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)
  root "articles#index"
  resources :articles do
    resources :comments
  end
  match 'about', to: 'articles#about', via: :get
  get '/doctors', to: 'doctors#show'
end
