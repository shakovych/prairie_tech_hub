class HomeController < ApplicationController
  def index
    @featured_products =
      Product.active
             .featured
             .limit(8)

    @categories =
      Category.order(:name)
  end
end
