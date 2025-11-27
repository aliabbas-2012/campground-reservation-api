# Admin routes - for administrative operations
# These routes are for admin users (future admin-specific endpoints can be added here)
Rails.application.routes.draw do
  scope "/admin/api/v1", module: "api/v1" do
    # Admin-specific resources (reuse same controllers with admin permissions)
    resources :categories, only: [:index]
    resources :products, only: [:index, :show]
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

