Rails.application.routes.draw do
  get "analytics/index"
  get "analytics/show"
  root "rates#new"
  resources :rates, only: [:index, :new, :create, :show]
  
  get "analytics", to: "analytics#index"
  get "analytics/scenario", to: "analytics#show", as: :analytics_scenario
  
  get "settings", to: "settings#index"
  post "settings/address", to: "settings#create_address"
  delete "settings/address/:id", to: "settings#destroy_address", as: :delete_address
  post "settings/token", to: "settings#create_token"
  delete "settings/token/:id", to: "settings#destroy_token", as: :delete_token
  post "settings/scenario", to: "settings#create_scenario"
  delete "settings/scenario/:id", to: "settings#destroy_scenario", as: :delete_scenario
end
