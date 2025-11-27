class Ability
  include CanCan::Ability

  def initialize(user)
    user ||= User.new(role: Role.new(name: "guest", permissions: {}))

    # Allow API access for authenticated users
    can :access, :api if user.persisted?

    case user.role&.name&.downcase
    when "admin"
      can :manage, :all
    when "operator"
      operator_permissions
    else
      can :read, Product
      can :read, Category
    end
  end

  private

  def operator_permissions
    can :read, Product
    can :read, Category
    can :manage, Reservation
    can :manage, GroupBooking
  end
end

