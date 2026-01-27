Rails.application.routes.draw do
  root 'home#index'
  get '/login', to: 'sessions#login'
  get '/callback', to: 'sessions#callback'
end
