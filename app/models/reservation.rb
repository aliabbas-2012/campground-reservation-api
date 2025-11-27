class Reservation < ApplicationRecord
  before_validation :assign_reservation_number, on: :create
  before_validation :calculate_nights_and_totals
  before_save :set_confirmed_at_if_confirmed

  belongs_to :product
  belongs_to :user
  has_many :group_booking_reservations, dependent: :destroy
  has_many :group_bookings, through: :group_booking_reservations

  STATUSES = %w[pending confirmed checked_in checked_out cancelled].freeze

  validates :reservation_number, presence: true, uniqueness: true
  validates :guest_name, :email, :check_in_date, :check_out_date, presence: true
  validates :number_of_guests, presence: true, numericality: { greater_than: 0 }
  validates :status, inclusion: { in: STATUSES }
  validates :check_out_date, comparison: { greater_than: :check_in_date }
  validate :no_date_overlap_for_same_product

  scope :pending, -> { where(status: "pending") }
  scope :confirmed, -> { where(status: "confirmed") }
  scope :checked_in, -> { where(status: "checked_in") }
  scope :active, -> { where(status: %w[confirmed checked_in]) }
  scope :active_or_pending, -> { where(status: %w[pending confirmed checked_in]) }

  def confirm!
    update!(status: "confirmed", confirmed_at: Time.current)
  end

  def check_in!
    update!(status: "checked_in", checked_in_at: Time.current)
  end

  def check_out!
    update!(status: "checked_out", checked_out_at: Time.current)
  end

  private

  def assign_reservation_number
    self.reservation_number ||= "RES-#{Time.current.to_i}#{SecureRandom.hex(2).upcase}"
  end

  def set_confirmed_at_if_confirmed
    if status == "confirmed" && confirmed_at.nil?
      self.confirmed_at = Time.current
    end
  end

  # Auto-calculate number of nights and pricing before validation
  def calculate_nights_and_totals
    return unless check_in_date && check_out_date && product

    # Calculate number of nights
    self.number_of_nights = (check_out_date - check_in_date).to_i

    # Set price per night from product
    self.price_per_night = product.price_per_night

    # Calculate subtotal: price_per_night * number_of_nights
    self.subtotal = (price_per_night * number_of_nights).round(2)

    # Calculate tax (if product has tax_rate)
    tax_rate = product.tax_rate || 0
    self.tax_total = (subtotal * tax_rate / 100.0).round(2)

    # Calculate total amount
    self.total_amount = (subtotal + tax_total).round(2)
  end

  # Efficient overlap validation: reject if dates overlap existing reservation for same product
  def no_date_overlap_for_same_product
    return unless check_in_date && check_out_date && product_id

    # Find conflicting reservations using efficient date range overlap logic
    # Two date ranges overlap if: start1 < end2 AND start2 < end1
    conflicting = Reservation
      .where(product_id: product_id)
      .where.not(id: id) # Exclude self when updating
      .where.not(status: %w[cancelled checked_out]) # Only check active/pending/confirmed reservations
      .where("check_in_date < ? AND check_out_date > ?", check_out_date, check_in_date)

    if conflicting.exists?
      errors.add(:base, "This campsite is already reserved for the selected dates")
    end
  end
end

