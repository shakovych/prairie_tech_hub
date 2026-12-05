class CheckoutsController < ApplicationController
  before_action :authenticate_user!

  def show
    cart = session[:cart] || {}

    if cart.empty?
      redirect_to cart_path, alert: "Your cart is empty."
      return
    end

    @products = Product.find(cart.keys)
    calculate_totals
  end

  def create
    order = OrderBuilderService.new(
      current_user,
      session[:cart] || {}
    ).build

    session[:cart] = {}

    redirect_to(
      order_path(order),
      notice: "Order created successfully."
    )
  end

  def create_session
    cart = session[:cart] || {}

    if cart.empty?
      redirect_to cart_path, alert: "Your cart is empty."
      return
    end

    stripe_session = StripeCheckoutService.new(
      current_user,
      cart
    ).create_session

    session[:stripe_session_id] = stripe_session.id

    redirect_to(
      stripe_session.url,
      allow_other_host: true
    )
  end

  def success
    session_id = session[:stripe_session_id]

    if session_id.blank?
      redirect_to cart_path, alert: "Missing payment session."
      return
    end

    stripe_session = Stripe::Checkout::Session.retrieve(session_id)

    unless stripe_session.payment_status == "paid"
      redirect_to(
        cart_path,
        alert: "Payment failed."
      )
      return
    end

    order = OrderBuilderService.new(
      current_user,
      session[:cart] || {}
    ).build

    order.update!(
      status: "paid",
      stripe_session_id: stripe_session.id,
      stripe_payment_id: stripe_session.payment_intent,
      stripe_customer_id: stripe_session.customer
    )

    session[:cart] = {}
    session.delete(:stripe_session_id)

    redirect_to(
      order_path(order),
      notice: "Payment successful."
    )
  end

  def cancel
    redirect_to(
      cart_path,
      alert: "Payment cancelled."
    )
  end

  private

  def calculate_totals
    subtotal = 0
    cart = session[:cart] || {}
    products = Product.find(cart.keys)

    products.each do |product|
      quantity = cart[product.id.to_s].to_i
      subtotal += product.price * quantity
    end

    province = current_user.province

    gst = subtotal * (province.gst_rate / 100.0)
    pst = subtotal * (province.pst_rate / 100.0)
    hst = subtotal * (province.hst_rate / 100.0)

    @subtotal = subtotal
    @gst = gst
    @pst = pst
    @hst = hst
    @grand_total = subtotal + gst + pst + hst
  end
end
