module Api
  module V1
    module Client
      class BaseController < ApplicationController
        require 'jwt'

        before_action :authenticate_user_from_token!
        before_action :authorize_user!

        private

        def authenticate_user_from_token!
          token = request.headers['Authorization']&.gsub(/^Bearer /, '')

          if token.present?
            begin
              secret = Rails.application.credentials.secret_key_base || ENV.fetch("SECRET_KEY_BASE") { "dev_secret_key_change_in_production" }
              decoded = JWT.decode(token, secret, true, { algorithm: 'HS256' })
              user_id = decoded[0]['sub']
              @current_user = User.find(user_id)
            rescue JWT::DecodeError, ActiveRecord::RecordNotFound => e
              render json: { error: "Invalid token" }, status: :unauthorized
            end
          else
            render json: { error: "Missing token" }, status: :unauthorized
          end
        end

        def authorize_user!
          authorize! :access, :api
        end

        def current_user
          @current_user
        end
      end
    end
  end
end

