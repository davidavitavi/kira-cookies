class PaymentsController < ApplicationController
  allow_unauthenticated_access

  def update
    @order = Order.find_by!(token: params[:order_token])

    unless @order.pending_payment?
      redirect_to order_path(@order), alert: "Este pedido ya tiene un pago registrado."
      return
    end

    if @order.submit_payment(payment_params)
      redirect_to order_path(@order), notice: "¡Pago recibido! Te confirmaremos por WhatsApp."
    else
      render "orders/show", status: :unprocessable_content
    end
  end

  private

  def payment_params
    params.expect(order: [:payment_method, :payment_reference, :payment_receipt])
  end
end