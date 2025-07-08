Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token
resource :sign_up

  # get "comments/new"
  # get "comments/show"
  # get "comments/create"
  # get "comments/edit"
  # get "comments/update"
  # get "comments/destroy"
  # get "posts/index"
  # get "posts/show"
  # get "posts/new"
  # get "posts/create"
  # get "posts/edit"
  # get "posts/update"
  # get "posts/destroy"
  # get "users/index"
  # get "users/show"
  # get "users/new"
  # get "users/create"
  # get "users/edit"
  # get "users/update"
  # get "users/destroy"
  # get "scores/index"
  # get "scores/show"
  # get "scores/new"
  # get "scores/create"
  # get "scores/edit"
  # get "scores/update"
  # get "scores/destroy"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  resources :users #, :scores
  # resources :posts do
  #   resources :comments
  # end

resources :posts do
  resources :comments
  resources :scores, only: [:create, :destroy]
end

resources :comments do
    resources :scores, only: [:create, :destroy]
end
  root "posts#index"
  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
