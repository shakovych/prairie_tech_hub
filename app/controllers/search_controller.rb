class SearchController < ApplicationController
  def index
    @categories =
      Category.order(:name)

    @products =
      Product.includes(:category)

    if params[:keywords].present?
      @products =
        @products.where(
          "name LIKE ? OR description LIKE ?",
          "%#{params[:keywords]}%",
          "%#{params[:keywords]}%"
        )
    end

    if params[:category_id].present?
      @products =
        @products.where(
          category_id: params[:category_id]
        )
    end

    @products =
      @products.page(params[:page]).per(12)
  end
end
