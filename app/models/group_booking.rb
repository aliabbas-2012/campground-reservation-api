class GroupBooking < ApplicationRecord
  before_validation :calculate_nights_and_totals, on: :create, on: :update
  before_save :set_confirmed_at_if_confirmed

  belongs_to :user
  has_many :group_booking_reservations, dependent: :destroy
  has_many :reservations, through: :group_booking_reservations

  STATUSES = %w[pending confirmed checked_in checked_out cancelled].freeze

  validates :group_name, :contact_name, :contact_email, :check_in_date, :check_out_date, presence: true
  validates :total_sites, :total_guests, presence: true, numericality: { greater_than: 0 }
  validates :status, inclusion: { in: STATUSES }
  validates :check_out_date, comparison: { greater_than: :check_in_date }

  scope :pending, -> { where(status: "pending") }
  scope :confirmed, -> { where(status: "confirmed") }
  scope :checked_in, -> { where(status: "checked_in") }
  scope :active, -> { where(status: %w[confirmed checked_in]) }

  def calculate_nights_and_totals
    return unless check_in_date && check_out_date

    self.number_of_nights = (check_out_date - check_in_date).to_i
    # Total amount is calculated from associated reservations
    self.total_amount = reservations.sum(&:total_amount).round(2)
  end

  def confirm!
    update!(status: "confirmed", confirmed_at: Time.current)
    reservations.each(&:confirm!)
  end

  def check_in!
    update!(status: "checked_in")
    reservations.each(&:check_in!)
  end

  def check_out!
    update!(status: "checked_out")
    reservations.each(&:check_out!)
  end

  private

  def set_confirmed_at_if_confirmed
    if status == "confirmed" && confirmed_at.nil?
      self.confirmed_at = Time.current
    end
  end
end

