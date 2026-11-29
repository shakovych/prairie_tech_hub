class OrderBuilderService
  def initialize(user, cart)
    @user = user
    @cart = cart
  end

  def build
    subtotal = 0

    products =
      Product.find(@cart.keys)

    products.each do |product|
      subtotal +=
        product.price *
        @cart[product.id.to_s]
    end

    province =
      @user.province

    gst =
      subtotal * (province.gst_rate / 100)

    pst =
      subtotal * (province.pst_rate / 100)

    hst =
      subtotal * (province.hst_rate / 100)

    total =
      subtotal + gst + pst + hst

    order =
      Order.create!(
        user: @user,

        status: "pending",

        subtotal: subtotal,

        gst_amount: gst,
        pst_amount: pst,
        hst_amount: hst,

        total_amount: total
      )

    products.each do |product|

      quantity =
        @cart[product.id.to_s]

      OrderItem.create!(
        order: order,

        product: product,

        quantity: quantity,

        product_name:
          product.name,

        product_price:
          product.price,

        line_total:
          quantity * product.price
      )

    end

    order
  end
end