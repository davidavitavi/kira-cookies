module Admin
  class ProductsController < BaseController
    before_action :set_product, only: [:edit, :update]

    def index
      @products = Product.order(:name)
    end

    def new
      @product = Product.new(active: true)
    end

    def create
      @product = Product.new(product_params)
      if @product.save
        redirect_to admin_products_path, notice: "Galleta creada."
      else
        render :new, status: :unprocessable_content
      end
    end

    def edit
    end

    def update
      if @product.update(product_params)
        redirect_to admin_products_path, notice: "Galleta actualizada."
      else
        render :edit, status: :unprocessable_content
      end
    end

    private

    def set_product
      @product = Product.find(params[:id])
    end

    def product_params
      params.expect(product: [:name, :description, :price, :active, :photo])
    end
  end
end