module ApplicationHelper
  STATUS_LABELS = {
    "pending_payment"   => "Esperando pago",
    "payment_submitted" => "Pago en revisión",
    "confirmed"         => "Confirmado",
    "ready"             => "Listo",
    "completed"         => "Entregado",
    "cancelled"         => "Cancelado"
  }.freeze

  PAYMENT_LABELS = {
    "pago_movil" => "Pago Móvil",
    "zelle"      => "Zelle",
    "cash_usd"   => "Efectivo (USD) al recibir"
  }.freeze

  def money(cents)
    number_to_currency(cents / 100.0, locale: :en)
  end

  def status_label(order)
    STATUS_LABELS.fetch(order.status, order.status.humanize)
  end

  def payment_label(method)
    PAYMENT_LABELS.fetch(method.to_s, method.to_s.humanize)
  end

  def whatsapp_url(message)
    "https://wa.me/#{PaymentDetails::WHATSAPP}?text=#{ERB::Util.url_encode(message)}"
  end
end
