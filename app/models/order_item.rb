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
  def self.ransackable_attributes(_auth_object = nil)
  %w[
    id
    quantity
    product_price
    line_total
    order_id
    product_id
    created_at
    updated_at
  ]
end

def self.ransackable_associations(_auth_object = nil)
  %w[
    order
    product
  ]
end
end
