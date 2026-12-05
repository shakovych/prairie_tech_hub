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

    app_host =
      ENV.fetch(
        "APP_HOST",
        "http://127.0.0.1:3000"
      )

    Stripe::Checkout::Session.create(
      allowed_payment_method_types: ["card"],
      line_items: line_items,
      mode: "payment",

      success_url:
        "#{app_host}/checkout/success",

      cancel_url:
        "#{app_host}/checkout/cancel"
    )

  end
end