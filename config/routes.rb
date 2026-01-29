Rails.application.routes.draw do
  root "boards#index"
  
  resources :boards do
    resources :cards, only: [:create, :destroy, :edit, :update] do
      member do
        post :vote
      end
    end
  end
  get "up" => "rails/health#show", as: :rails_health_check
end
