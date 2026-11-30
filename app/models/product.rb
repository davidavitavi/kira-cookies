class Product < ApplicationRecord
  has_one_attached :photo
  has_many :order_items

  validates :name, presence: true
  validates :price_cents, numericality: { only_integer: true, greater_than: 0 }

  scope :active, -> { where(active: true) }

  def price
    price_cents / 100.0
  end
end