class User < ApplicationRecord
  devise :database_authenticatable, :jwt_authenticatable, jwt_revocation_strategy: JwtDenylist

  belongs_to :role
  has_many :reservations, dependent: :restrict_with_exception
  has_many :group_bookings, dependent: :restrict_with_exception

  validates :email, presence: true, uniqueness: true
end

