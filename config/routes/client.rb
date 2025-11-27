# Client routes - for POS operators and authenticated clients
# These routes require authentication and are used by POS operators
Rails.application.routes.draw do
  scope "/api/v1/client", module: "api/v1/client" do
    # Resources accessible to clients/POS operators
    resources :categories, only: [:index]
    resources :products, only: [:index, :show] do
      member do
        get :availability
      end
    end
    resources :reservations do
      member do
        post :confirm
        post :check_in
        post :check_out
      end
    end
    resources :group_bookings do
      member do
        post :confirm
        post :check_in
        post :check_out
      end
    end
  end
end

