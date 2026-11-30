class ProductsController < ApplicationController
  allow_unauthenticated_access

  def index
    @products = Product.active.order(:name)
  end

  def show
    @product = Product.active.find(params[:id])
  end
end