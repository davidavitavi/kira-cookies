class Cart
  MAX_PER_ITEM = 50

  Line = Struct.new(:product, :quantity) do
    def subtotal_cents
      product.price_cents * quantity
    end
  end

  def initialize(session)
    @session = session
    @session[:cart] ||= {}
  end

  def add(product_id, quantity = 1)
    key = product_id.to_s
    new_quantity = items.fetch(key, 0) + quantity.to_i
    items[key] = new_quantity.clamp(1, MAX_PER_ITEM)
  end

  def update(product_id, quantity)
    key = product_id.to_s
    quantity = quantity.to_i
    if quantity > 0
      items[key] = [quantity, MAX_PER_ITEM].min
    else
      items.delete(key)
    end
  end

  def remove(product_id)
    items.delete(product_id.to_s)
  end

  def lines
    products = Product.active.where(id: items.keys).index_by { |p| p.id.to_s }
    items.filter_map do |id, quantity|
      Line.new(products[id], quantity) if products[id]
    end
  end

  def total_cents
    lines.sum(&:subtotal_cents)
  end

  def count
    items.values.sum
  end

  def empty?
    items.empty?
  end

  def clear
    @session[:cart] = {}
  end

  private

  def items
    @session[:cart]
  end
end