class Cart < ApplicationRecord
  has_many :cart_items, dependent: :destroy
  has_many :products, through: :cart_items

  def total
    cart_items.sum { |item| item.quantity * item.product.current_price }
  end

  def add_product(product)
    current_item = cart_items.find_by(product_id: product.id)
    if current_item
      current_item.quantity += 1
      current_item.save
    else
      cart_items.create(product_id: product.id, quantity: 1)
    end
  end
end
