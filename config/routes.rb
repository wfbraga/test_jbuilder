Rails.application.routes.draw do
  resources :veicles

  get "/clients", to: "clients#index"
  get "/clients/:id", to: "clients#show"
  post "/clients", to: "clients#create"
  delete "/clients/:id", to: "clients#destroy"
  match "/clients/:id", to: "clients#update", via: [:patch, :put]

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  root "home#index"
end
