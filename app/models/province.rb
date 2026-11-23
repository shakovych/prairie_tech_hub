class Province < ApplicationRecord
  has_many :users, dependent: :nullify

  validates :name,
            presence: true

  validates :code,
            presence: true,
            uniqueness: true

  validates :gst_rate,
            :pst_rate,
            :hst_rate,
            presence: true

  def total_tax_rate
    gst_rate + pst_rate + hst_rate
  end
end