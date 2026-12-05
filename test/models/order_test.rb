require "test_helper"

class OrderTest < ActiveSupport::TestCase

  test "status must be valid" do

    order = Order.new(
      status: "invalid_status"
    )

    assert_not(
      order.valid?
    )

  end

end