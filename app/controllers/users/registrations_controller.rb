# frozen_string_literal: true

class Users::RegistrationsController < Devise::RegistrationsController
  Devise::RegistrationsController 
  respond_to :json

  private 

  def respond_with(resource,_opts ={})
    if resource.persisted?
      render json: {status: 200, message: "sign up successfully"}, data: resource
    else
      render json: { 
       status: {message: "user could not create " }, errors: resource.errors.full_messages
      }, status::unprocessable_entity
    end
  end
end
