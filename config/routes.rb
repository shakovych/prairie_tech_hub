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

  resources :products,
            only: %i[index show]

  resources :categories,
            only: %i[show]

  resource :cart,
         only: [:show]

resource :checkout,
         only: %i[show create]

resources :orders,
          only: %i[index show]

post   "/cart/add/:id",
       to: "carts#add",
       as: :add_to_cart

patch  "/cart/update/:id",
       to: "carts#update",
       as: :update_cart

delete "/cart/remove/:id",
       to: "carts#remove",
       as: :remove_from_cart

  get "/search",
      to: "search#index"

  get "/about",
      to: "pages#about"

  get "/contact",
      to: "pages#contact"
end