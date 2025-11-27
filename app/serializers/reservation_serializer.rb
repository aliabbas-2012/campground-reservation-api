class ReservationSerializer < ActiveModel::Serializer
  attributes :id, :reservation_number, :guest_name, :email, :phone,
             :number_of_guests, :check_in_date, :check_out_date,
             :number_of_nights, :price_per_night, :subtotal, :tax_total,
             :total_amount, :status, :special_requests, :confirmed_at,
             :checked_in_at, :checked_out_at, :payment_method, :paid_at,
             :created_at, :updated_at
  belongs_to :product
  belongs_to :user

  # Convert decimal fields to floats for JSON serialization
  def price_per_night
    object.price_per_night.to_f
  end

  def subtotal
    object.subtotal.to_f
  end

  def tax_total
    object.tax_total.to_f
  end

  def total_amount
    object.total_amount.to_f
  end
end

