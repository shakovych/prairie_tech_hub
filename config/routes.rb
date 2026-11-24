Rails.application.routes.draw do
  devise_for :users

  devise_scope :user do
    get "/login",
        to: "devise/sessions#new",
        as: :login

    get "/signup",
        to: "devise/registrations#new",
        as: :signup

    delete "/logout",
           to: "devise/sessions#destroy",
           as: :logout
  end

  ActiveAdmin.routes(self)

  root "home#index"
end