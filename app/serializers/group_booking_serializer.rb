class GroupBookingSerializer < ActiveModel::Serializer
  attributes :id, :group_name, :contact_name, :contact_email, :contact_phone,
             :total_sites, :total_guests, :check_in_date, :check_out_date,
             :number_of_nights, :total_amount, :status, :special_requests,
             :confirmed_at, :created_at, :updated_at
  belongs_to :user
  has_many :reservations

  # Convert decimal field to float for JSON serialization
  def total_amount
    object.total_amount.to_f
  end
end

