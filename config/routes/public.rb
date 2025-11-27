# Public routes - no authentication required
# These routes are accessible without authentication
Rails.application.routes.draw do
  scope "/api/v1/public", module: "api/v1/public" do
    # Authentication endpoints (public access)
    post "auth/login", to: "sessions#create"
    delete "auth/logout", to: "sessions#destroy"
  end
end

