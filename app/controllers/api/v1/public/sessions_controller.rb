module Api
  module V1
    module Public
      class SessionsController < ApplicationController
        # No authentication required for login endpoint
        # This controller doesn't inherit from BaseController, so no need to skip authentication

        def create
          user = User.find_by(email: params[:user][:email])

          if user && user.valid_password?(params[:user][:password])
            # Generate JWT token manually using the same secret as Devise
            payload = {
              sub: user.id.to_s,
              jti: user.jti,
              exp: 1.day.from_now.to_i,
              scp: 'user'
            }
            secret = Rails.application.credentials.secret_key_base || ENV.fetch("SECRET_KEY_BASE") { "dev_secret_key_change_in_production" }

            require 'jwt'
            token = JWT.encode(payload, secret, 'HS256')

            render json: {
              user: UserSerializer.new(user).as_json,
              token: token
            }, status: :ok
          else
            render json: { error: "Invalid email or password" }, status: :unauthorized
          end
        rescue => e
          Rails.logger.error "Login error: #{e.message}"
          Rails.logger.error e.backtrace.join("\n")
          render json: { error: "Authentication failed: #{e.message}" }, status: :unauthorized
        end

        def destroy
          # For JWT, logout is handled client-side by removing the token
          # Optionally, we could add the token to a denylist here
          render json: { message: "Signed out successfully" }, status: :ok
        end
      end
    end
  end
end

