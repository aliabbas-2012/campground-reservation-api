class ProductSerializer < ActiveModel::Serializer
  attributes :id, :name, :sku, :barcode, :description, :image_url, 
             :price_per_night, :tax_rate, :max_guests, :is_active
  belongs_to :category

  # Convert decimal fields to floats for JSON serialization
  def price_per_night
    object.price_per_night.to_f
  end

  def tax_rate
    object.tax_rate.to_f
  end
end

