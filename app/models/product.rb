class Product < ApplicationRecord
  belongs_to :category

  has_many :order_items,
           dependent: :restrict_with_exception

  has_one_attached :image

  validates :name,
            presence: true,
            uniqueness: true

  validates :description,
            presence: true,
            length: { minimum: 50 }

  validates :price,
            presence: true,
            numericality: {
              greater_than: 0
            }

  validates :stock_quantity,
            numericality: {
              greater_than_or_equal_to: 0
            }

  scope :active, -> { where(active: true) }

  scope :featured, -> { where(featured: true) }

  scope :on_sale, -> { where(on_sale: true) }

  scope :recent, -> {
    order(updated_at: :desc)
  }

  def in_stock?
    stock_quantity.positive?
  end

  def thumbnail
  image.variant(
    resize_to_fill: [ 300, 300 ]
  )
end

def medium
  image.variant(
    resize_to_limit: [ 800, 800 ]
  )
end

def large
  image.variant(
    resize_to_limit: [ 1400, 1400 ]
  )
end

  def self.ransackable_attributes(_auth_object = nil)
  %w[
    id
    name
    description
    price
    stock_quantity
    active
    featured
    on_sale
    created_at
    updated_at
    category_id
  ]
end

def self.ransackable_associations(_auth_object = nil)
  %w[
    category
    order_items
  ]
end
end
