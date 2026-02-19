Rails.application.routes.draw do
  devise_for :users, 
  path: "",
  path_params: {
    sign_in: "login",
    sign_out: "logut",
    registration: "signup"
  },controllers: {
    sessions: 'users/sessions',
    registration: 'users/registration'
  }

  namespace :api do 
    resources :orders, only: [:create]
    get "sku_summary/:sku", to: "sku_state#show"
  end
end
