Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    namespace :v1 do
      resources :posts, only: [ :index, :show, :create, :update, :destroy ] do
        collection do
          get :mine
        end
        resource :agris, only: [ :create, :destroy ]
        resources :result_logs, only: [ :create, :update ]
        resources :comments, only: [ :index, :create, :destroy ]
      end
      resources :users, only: [ :show ] do
        collection do
          get :me
          patch :me, action: :update_me
        end
      end
    end
  end
end
