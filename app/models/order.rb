class Order < ApplicationRecord
  has_secure_token :token
  has_many :order_items, dependent: :destroy
  has_many :products, through: :order_items
  has_one_attached :payment_receipt

  enum :fulfillment, { pickup: 0, delivery: 1 }, validate: true
  enum :status, { pending_payment: 0, payment_submitted: 1, confirmed: 2,
                  ready: 3, completed: 4, cancelled: 5 }, default: :pending_payment
  enum :payment_method, { pago_movil: 0, zelle: 1, cash_usd: 2, bank_transfer: 3 },
       validate: { allow_nil: true }

  validates :customer_name, :phone, :ready_on, presence: true
  validates :address, presence: true, if: :delivery?
  validate :ready_on_not_in_past
  validate :must_have_items

  def to_param
    token
  end

  def calculate_total
    self.total_cents = order_items.sum(&:subtotal_cents)
  end

  private

  def ready_on_not_in_past
    if ready_on.present? && ready_on < Date.current
      errors.add(:ready_on, "can't be in the past")
    end
  end

  def must_have_items
    errors.add(:base, "Order has no items") if order_items.empty?
  end
end