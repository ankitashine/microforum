Rails.application.routes.draw do
  resources :ideas do
    resources :comments, only: [:create]
  end
  root "ideas#index"
end
