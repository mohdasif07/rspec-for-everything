Rails.application.routes.draw do
  resources :users do
    resources :tasks, only: %i[index new create update]
  end

  root "tasks#index"
end
