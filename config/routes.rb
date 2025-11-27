Rails.application.routes.draw do
  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Mount modular route files (3 namespaces only)
  draw :public
  draw :client
  draw :admin

  # Mount external services (uncomment and configure as needed)
  # mount Sidekiq::Web => "/sidekiq" if defined?(Sidekiq)
  # mount Rswag::Api::Engine => "/api-docs" if defined?(Rswag::Api::Engine)
  # mount Rswag::Ui::Engine => "/api-docs" if defined?(Rswag::Ui::Engine)

  # Ping endpoint for health checks
  # get "ping", to: "health#ping"

  # Tracking endpoint (if needed)
  # post "tracking", to: "tracking#create"

  # Short URL endpoint (if needed)
  # get "s/:slug", to: "short_urls#show", as: :short_url
end

