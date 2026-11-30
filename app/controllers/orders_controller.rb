class OrdersController < ApplicationController
  allow_unauthenticated_access
  before_action :require_cart, only: [:new, :create]

  def new
    @order = Order.new(fulfillment: :pickup, ready_on: Date.tomorrow)
    @lines = current_cart.lines
  end

  def create
    @order = Order.new(order_params)
    @lines = current_cart.lines

    @lines.each do |line|
      @order.order_items.build(
        product: line.product,
        quantity: line.quantity,
        unit_price_cents: line.product.price_cents
      )
    end
    @order.calculate_total

    if @order.save
      current_cart.clear
      redirect_to order_path(@order)
    else
      render :new, status: :unprocessable_content
    end
  end

  def show
    @order = Order.find_by!(token: params[:token])
  end

  private

  def order_params
    params.expect(order: [:customer_name, :phone, :fulfillment, :address, :ready_on, :notes])
  end

  def require_cart
    redirect_to root_path, alert: "Tu carrito está vacío" if current_cart.empty?
  end
end