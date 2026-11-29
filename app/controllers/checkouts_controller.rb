class CheckoutsController < ApplicationController
  before_action :authenticate_user!

  def show
    @products =
      Product.find(
        session[:cart].keys
      )

    calculate_totals
  end

  def create
    order =
      OrderBuilderService.new(
        current_user,
        session[:cart]
      ).build

    session[:cart] = {}

    redirect_to(
      order_path(order),
      notice: "Order created successfully."
    )
  end

  private

  def calculate_totals
    subtotal = 0

    products =
      Product.find(
        session[:cart].keys
      )

    products.each do |product|
      quantity =
        session[:cart][product.id.to_s]

      subtotal +=
        product.price * quantity
    end

    province =
      current_user.province

    gst =
      subtotal * (province.gst_rate / 100)

    pst =
      subtotal * (province.pst_rate / 100)

    hst =
      subtotal * (province.hst_rate / 100)

    @subtotal = subtotal
    @gst = gst
    @pst = pst
    @hst = hst

    @grand_total =
      subtotal + gst + pst + hst
  end
end