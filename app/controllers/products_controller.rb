class ProductsController < ApplicationController
  def index
    @products =
      Product.active
             .includes(:category)
             .page(params[:page])
             .per(12)

    case params[:filter]
    when "sale"
      @products = @products.on_sale
    when "featured"
      @products = @products.featured
    when "recent"
      @products = @products.recent
    end
  end

  def show
    @product =
      Product.find(params[:id])
  end
end
