class Order < ApplicationRecord
  has_many :order_items, dependent: :destroy
  has_many :products, through: :order_items
  has_one_attached :payment_receipt

  enum :fulfillment, { pickup: 0, delivery: 1 }
  enum :status, { pending_payment: 0, payment_submitted: 1, confirmed: 2,
                  ready: 3, completed: 4, cancelled: 5 }, default: :pending_payment
  enum :payment_method, { pago_movil: 0, zelle: 1, cash_usd: 2, bank_transfer: 3 }

  validates :customer_name, :phone, :ready_on, :fulfillment, presence: true
  validates :address, presence: true, if: :delivery?

  def calculate_total
    self.total_cents = order_items.sum(&:subtotal_cents)
  end
end