class StripeCheckoutService
  def initialize(user, cart)
    @user = user
    @cart = cart
  end

  def create_session
    products =
      Product.find(@cart.keys)

    line_items =
      products.map do |product|
        quantity =
          @cart[product.id.to_s].to_i

        {
          price_data: {
            currency: "cad",
            product_data: {
              name: product.name
            },
            unit_amount:
              (product.price * 100).to_i
          },
          quantity: quantity
        }
      end

    Stripe::Checkout::Session.create(
      allowed_payment_method_types: ["card"],
      line_items: line_items,
      mode: "payment",
      success_url:
        Rails.application.routes.url_helpers.checkout_success_url(
          host: "127.0.0.1",
          port: 3000
        ),
      cancel_url:
        Rails.application.routes.url_helpers.checkout_cancel_url(
          host: "127.0.0.1",
          port: 3000
        )
    )
  end
end