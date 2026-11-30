class Product < ApplicationRecord
  has_one_attached :photo
  has_many :order_items

  validates :name, presence: true
  validates :price_cents, numericality: { only_integer: true, greater_than: 0 }

  scope :active, -> { where(active: true) }

  def price
    price_cents && price_cents / 100.0
  end

  def price=(value)
    self.price_cents = (BigDecimal(value.to_s.tr(",", ".")) * 100).round
  rescue ArgumentError
    self.price_cents = nil
  end
end