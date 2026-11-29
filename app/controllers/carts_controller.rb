class CartsController < ApplicationController
  before_action :initialize_cart

  def show
    @products =
      Product.find(
        session[:cart].keys
      )

    calculate_totals
  end

  def add
    product =
      Product.find(params[:id])

    session[:cart][product.id.to_s] ||= 0

    session[:cart][product.id.to_s] += 1

    redirect_to(
      cart_path,
      notice: "#{product.name} added to cart."
    )
  end

  def update
    quantity =
      params[:quantity].to_i

    if quantity <= 0
      session[:cart].delete(
        params[:id]
      )
    else
      session[:cart][params[:id]] =
        quantity
    end

    redirect_to cart_path
  end

  def remove
    session[:cart].delete(
      params[:id]
    )

    redirect_to(
      cart_path,
      notice: "Item removed."
    )
  end

  private

  def initialize_cart
    session[:cart] ||= {}
  end

  def calculate_totals
    @subtotal = 0

    @products.each do |product|
      quantity =
        session[:cart][product.id.to_s]

      @subtotal +=
        product.price * quantity
    end
  end
end
