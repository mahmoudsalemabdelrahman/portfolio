Rails.application.routes.draw do
  resource :session, only: [ :new, :create, :destroy ]
  resources :passwords, param: :token, only: [ :new, :create, :edit, :update ]
  root "home#index"

  # Admin override for projects
  scope "/admin" do
    resources :projects, except: [ :show ]
  end

  # Public Routes
  resources :projects, only: [ :index, :show ]

  # Admin Routes
  get "/dashboard", to: "dashboard#index"

  # Setting Routes (Singular resource since there's only one setting record)
  get "/settings", to: "settings#edit"
  patch "/settings", to: "settings#update"

  get "/language/:locale", to: "application#change_language", as: :change_language

  get "up" => "rails/health#show", as: :rails_health_check

  # Catch-all route for 404s (Exempting Rails system routes like Active Storage)
  match "*path", to: redirect("/"), via: :all, constraints: lambda { |req|
    req.path.exclude?("rails/active_storage") && req.path.exclude?("rails/conductor")
  }
end
