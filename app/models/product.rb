class Product < ApplicationRecord
  belongs_to :category
  has_many :cart_items, dependent: :destroy
  has_many :product_tags, dependent: :destroy
  has_many :tags, through: :product_tags
  has_one_attached :image

  validates :name, presence: true
  validates :description, presence: true
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0.01 }
  validates :quantity, presence: true, numericality: { greater_than_or_equal_to: 0 }

  def current_price
    on_sale? ? sale_price : price
  end

  def self.ransackable_attributes(_auth_object = nil)
    %w[id name description price quantity category_id on_sale sale_price image_url
       created_at updated_at]
  end

  def self.ransackable_associations(_auth_object = nil)
    %w[category image_attachment image_blob tags product_tags]
  end
end
