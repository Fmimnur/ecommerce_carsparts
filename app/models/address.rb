class Address < ApplicationRecord
  belongs_to :user
  belongs_to :province

  validates :street, presence: true
  validates :city, presence: true
  validates :postal_code, presence: true

  def self.ransackable_attributes(_auth_object = nil)
    %w[id user_id street city province_id postal_code created_at updated_at]
  end

  def self.ransackable_associations(_auth_object = nil)
    %w[user province]
  end
end
