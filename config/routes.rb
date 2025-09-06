Rails.application.routes.draw do
  get "fitness_logs/index"
  get "fitness_logs/show"
  get "fitness_logs/new"
  get "fitness_logs/create"
  get "recommend_recipes/index"
  get "meal_logs/index"
  get "meal_logs/show"
  get "meal_logs/new"
  get "meal_logs/create"
  get "meal_cards/index"
  get "meal_cards/show"
  get "meal_cards/new"
  get "meal_cards/create"
  get "meal_cards/edit"
  get "meal_cards/update"
  get "meal_cards/destroy"

  get 'signup', to: 'users#new', as: 'signup'
  get 'login', to: 'sessions#new', as: 'login'
  delete 'logout', to: 'sessions#destroy', as: 'logout'


  resources :users
  resource :session, only: [:new, :create, :destroy]
  resources :meal_cards do
    post 'log', to: 'meal_logs#quick_create', on: :member
  end
  resources :meal_logs, only: [:index, :show, :new, :create] do
    post "recommend", to: "recommend_recipes#recommend", as: :recommend_recipes
  end

  resources :fitness_logs, only: [:index, :new, :create]


  root "home#index"
  
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
  

  
end
