Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token
  resources :devices, only: %i[index show] do
    resources :tasks, only: :create
  end
  get "catalog/:kind", to: "catalog#index", as: :catalog
  root "devices#index"
end
