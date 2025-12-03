class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :product

  validates :quantity, presence: true, numericality: { greater_than: 0 }
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }

  def subtotal
    quantity * price
  end

  def self.ransackable_attributes(_auth_object = nil)
    %w[id order_id product_id quantity price created_at updated_at]
  end

  def self.ransackable_associations(_auth_object = nil)
    %w[order product]
  end
end
