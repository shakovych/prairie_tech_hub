class User < ApplicationRecord
  devise :database_authenticatable,
         :registerable,
         :recoverable,
         :rememberable,
         :validatable

  belongs_to :province

  has_many :orders,
           dependent: :destroy

  validates :first_name,
            presence: true

  validates :last_name,
            presence: true

  validates :address,
          presence: true

  validates :city,
            presence: true

  validates :province,
            presence: true

  validates :postal_code,
            length: {
              minimum: 6
            },
            allow_blank: true

  def full_name
    "#{first_name} #{last_name}"
  end

  def admin?
    admin
  end
end