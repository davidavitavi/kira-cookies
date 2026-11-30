class Order < ApplicationRecord
  RECEIPT_TYPES = %w[image/jpeg image/png image/webp image/heic application/pdf].freeze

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
  validate :ready_on_not_in_past, on: :create
  validate :must_have_items

  with_options on: :payment do
    validates :payment_method, presence: true
    validates :payment_reference, presence: true, unless: :cash_usd?
    validate :receipt_attached_and_valid, unless: :cash_usd?
  end

  def to_param
    token
  end

  def calculate_total
    self.total_cents = order_items.sum(&:subtotal_cents)
  end

  def submit_payment(attributes)
    assign_attributes(attributes)
    self.status = :payment_submitted
    return true if save(context: :payment)

    self.status = :pending_payment
    false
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

  def receipt_attached_and_valid
    if !payment_receipt.attached?
      errors.add(:payment_receipt, "must be attached")
    elsif !payment_receipt.blob.content_type.in?(RECEIPT_TYPES)
      errors.add(:payment_receipt, "must be an image or PDF")
    elsif payment_receipt.blob.byte_size > 5.megabytes
      errors.add(:payment_receipt, "must be under 5 MB")
    end
  end
end