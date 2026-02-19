require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module MyApiApp
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 8.1
    config.api_only = true
    # config.middleware.use ActionDispatch::Cookies
    # config.middleware.use
    # ActionDispatch::Session::CookieStore
    # config.middleware.use ActionDispatch::Flash
  end
end
