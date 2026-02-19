# frozen_string_literal: true

class Users::SessionsController < Devise::SessionsController
  Devise::SessionsController
  respond_to :json
  private

  def respond_with(resource, _ops = {})
    render json:{
      status: { code: 200, message: "logged in successfully"}, data: resource
    }
  end

  def respond_to_on_destroy
    render json: {
      status: 200, message: "logged out successfully"
    }
  end

end
