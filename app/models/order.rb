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
  def self.ransackable_attributes(_auth_object = nil)
  %w[
    id
    status
    subtotal
    total_amount
    user_id
    created_at
    updated_at
  ]
end

def self.ransackable_associations(_auth_object = nil)
  %w[
    user
    order_items
  ]
end
end
