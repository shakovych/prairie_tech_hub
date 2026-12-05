require "test_helper"

class ProductsControllerTest <
  ActionDispatch::IntegrationTest

  test "products page loads" do

    get products_url

    assert_response :success

  end

end