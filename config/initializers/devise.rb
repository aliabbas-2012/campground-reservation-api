# frozen_string_literal: true

# Use this hook to configure devise mailer, warden hooks and so forth.
# Many of these configuration options can be set straight in your model.
Devise.setup do |config|
  # The secret key used by Devise. Devise uses this key to generate
  # random tokens. Changing this key will render invalid all existing
  # confirmation, reset password and unlock tokens in the database.
  config.secret_key = Rails.application.credentials.secret_key_base || ENV.fetch("SECRET_KEY_BASE") { "dev_secret_key_change_in_production" }

  # ==> Controller configuration
  # Configure the parent class to the devise controllers.
  config.parent_controller = "ApplicationController"

  # ==> Mailer Configuration
  config.mailer_sender = "please-change-me-at-config-initializers-devise@example.com"

  # ==> ORM configuration
  require "devise/orm/active_record"

  # ==> Configuration for any authentication mechanism
  config.authentication_keys = [:email]
  config.case_insensitive_keys = [:email]
  config.strip_whitespace_keys = [:email]

  # ==> Configuration for :database_authenticatable
  config.password_length = 6..128
  config.email_regexp = /\A[^@\s]+@[^@\s]+\z/

  # ==> Configuration for :jwt_authenticatable
  config.jwt do |jwt|
    jwt.secret = Rails.application.credentials.secret_key_base || ENV.fetch("SECRET_KEY_BASE") { "dev_secret_key_change_in_production" }
    jwt.expiration_time = 1.day.to_i
    jwt.dispatch_requests = [
      ["POST", %r{^/api/v1/auth/login$}]
    ]
    jwt.revocation_requests = [
      ["DELETE", %r{^/api/v1/auth/logout$}]
    ]
  end

  # ==> Configuration for :timeoutable
  config.timeout_in = 30.minutes

  # ==> Configuration for :lockable
  # Defines which strategy will be used to lock an account.
  # config.lock_strategy = :failed_attempts

  # ==> Configuration for :recoverable
  # config.reset_password_within = 6.hours

  # ==> Scopes configuration
  config.scoped_views = false

  # ==> OmniAuth
  # config.omniauth :github, 'APP_ID', 'APP_SECRET', scope: 'user,public_repo'

  # ==> Warden configuration
  # For API-only apps, we handle authentication in controllers
end

