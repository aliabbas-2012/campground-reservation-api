class GroupBookingReservation < ApplicationRecord
  belongs_to :group_booking
  belongs_to :reservation
end

