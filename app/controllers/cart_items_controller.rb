class CartItemsController < ApplicationController
  allow_unauthenticated_access

  def create
    product = Product.active.find(params[:product_id])
    current_cart.add(product.id, params.fetch(:quantity, 1))
    redirect_to cart_path, notice: "#{product.name} agregada al carrito"
  end

  def update
    current_cart.update(params[:id], params[:quantity])
    redirect_to cart_path
  end

  def destroy
    current_cart.remove(params[:id])
    redirect_to cart_path, status: :see_other
  end
end