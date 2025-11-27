class ApplicationController < ActionController::API
  # API-only app - no CSRF protection needed
  # include ActionController::RequestForgeryProtection
  # protect_from_forgery with: :null_session

  include Devise::Controllers::Helpers
  include CanCan::ControllerAdditions

  rescue_from CanCan::AccessDenied do |exception|
    render json: { error: "Access denied" }, status: :forbidden
  end
end
