module Admin
  class OrdersController < BaseController
    def index
      @status = params[:status].presence_in(Order.statuses.keys)
      @orders = Order.order(ready_on: :asc, created_at: :desc)
      @orders = if @status
        @orders.where(status: @status)
      else
        @orders.where.not(status: [:completed, :cancelled])
      end
    end

    def show
      @order = Order.includes(order_items: :product).find_by!(token: params[:id])
    end

    def update
      @order = Order.find_by!(token: params[:id])
      new_status = params.expect(order: [:status])[:status]

      if Order.statuses.key?(new_status) && @order.update(status: new_status)
        redirect_to admin_order_path(@order), notice: "Estado actualizado: #{helpers.status_label(@order)}"
      else
        redirect_to admin_order_path(@order), alert: "No se pudo actualizar el estado."
      end
    end
  end
end
