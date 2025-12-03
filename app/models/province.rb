class Province < ApplicationRecord
  has_many :addresses, dependent: :nullify

  validates :name, presence: true, uniqueness: true
  validates :abbr, presence: true, uniqueness: true

  def tax_rate
    hst.positive? ? hst : (gst + pst)
  end

  def self.ransackable_attributes(_auth_object = nil)
    %w[id name abbr gst pst hst created_at updated_at]
  end

  def self.ransackable_associations(_auth_object = nil)
    ['addresses']
  end
end
