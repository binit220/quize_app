Rails.application.routes.draw do
  root "public/quizzes#index"
  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"
  
  namespace :admin do
    get 'options/new'
    get 'options/create'
    get 'options/edit'
    get 'options/update'
    get 'options/destroy'
    get 'questions/new'
    get 'questions/create'
    get 'questions/edit'
    get 'questions/update'
    get 'questions/destroy'
    root "quizzes#index"
    resources :quizzes do
      resources :questions, except: [:index, :show] do
        resources :options
      end
    end
  end
  namespace :public do
    get 'responses/create'
    get 'responses/show'
    get 'quizzes/index'
    get 'quizzes/show'
    resources :quizzes, only: [:index, :show] do
      resources :responses, only: [:create, :show]
    end
  end
end
