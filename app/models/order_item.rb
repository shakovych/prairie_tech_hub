class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :product

  validates :quantity,
            numericality: {
              greater_than: 0
            }

  validates :product_price,
            presence: true

  validates :line_total,
            presence: true

  before_validation :calculate_total

  private

  def calculate_total
    return unless quantity && product_price

    self.line_total =
      quantity * product_price
  end
end