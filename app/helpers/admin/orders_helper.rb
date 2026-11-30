module Admin
  module OrdersHelper
    NEXT_ACTIONS = {
      "pending_payment"   => ["confirmed", "Confirmar pedido"],
      "payment_submitted" => ["confirmed", "Confirmar pago"],
      "confirmed"         => ["ready", "Marcar como listo"],
      "ready"             => ["completed", "Marcar como entregado"]
    }.freeze

    BADGE_CLASSES = {
      "pending_payment"   => "bg-gray-100 text-gray-700",
      "payment_submitted" => "bg-yellow-100 text-yellow-800",
      "confirmed"         => "bg-blue-100 text-blue-800",
      "ready"             => "bg-purple-100 text-purple-800",
      "completed"         => "bg-green-100 text-green-800",
      "cancelled"         => "bg-red-100 text-red-700"
    }.freeze

    def next_action(order)
      NEXT_ACTIONS[order.status]
    end

    def status_badge(order)
      tag.span status_label(order),
        class: "rounded-full px-3 py-1 text-xs font-semibold #{BADGE_CLASSES[order.status]}"
    end

    def filter_link_class(active)
      base = "rounded-full px-3 py-1"
      active ? "#{base} bg-amber-800 text-white" : "#{base} bg-white text-amber-900 hover:bg-amber-100"
    end

    def customer_whatsapp_url(order, message)
      digits = order.phone.to_s.gsub(/\D/, "")
      digits = "58#{digits.delete_prefix('0')}" if digits.start_with?("0")
      "https://wa.me/#{digits}?text=#{ERB::Util.url_encode(message)}"
    end
  end
end