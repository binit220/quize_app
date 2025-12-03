Rails.application.routes.draw do
  root "public/quizzes#index"
  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"
  
  namespace :admin do
    root "quizzes#index"
    resources :quizzes do
      resources :questions, except: [:index, :show] do
        resources :options
      end
    end
  end
  namespace :public do
    resources :quizzes, only: [:index, :show] do
      resources :responses, only: [:create, :show]
    end
  end
end
