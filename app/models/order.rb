class Order < ApplicationRecord
  belongs_to :user

  has_many :order_items,
           dependent: :destroy

  STATUSES = %w[
    pending
    paid
    shipped
    cancelled
  ].freeze

  validates :status,
            inclusion: {
              in: STATUSES
            }

  validates :subtotal,
            :total_amount,
            presence: true

  def paid?
    status == "paid"
  end

  def shipped?
    status == "shipped"
  end
end