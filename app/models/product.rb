class Product < ApplicationRecord
  belongs_to :category
  has_many :reservations, dependent: :restrict_with_exception

  validates :name, :sku, :price_per_night, presence: true
  validates :sku, uniqueness: true, allow_blank: true
  validates :barcode, uniqueness: true, allow_blank: true
  validates :price_per_night, numericality: { greater_than_or_equal_to: 0 }
end

