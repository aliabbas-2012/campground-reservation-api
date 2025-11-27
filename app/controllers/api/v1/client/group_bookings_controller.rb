module Api
  module V1
    module Client
      class GroupBookingsController < BaseController
        before_action :set_group_booking, only: [:show, :update, :destroy, :confirm, :check_in, :check_out]

        def index
          group_bookings = GroupBooking.includes(:reservations, :user).order(created_at: :desc)
          group_bookings = group_bookings.where(status: params[:status]) if params[:status].present?
          group_bookings = group_bookings.where("group_name ILIKE ? OR contact_name ILIKE ?",
                                                "%#{params[:q]}%", "%#{params[:q]}%") if params[:q].present?

          authorize! :read, GroupBooking
          render json: { group_bookings: group_bookings.map { |gb| GroupBookingSerializer.new(gb).as_json } }
        end

        def show
          authorize! :read, @group_booking
          render json: { group_booking: GroupBookingSerializer.new(@group_booking).as_json }
        end

        def create
          @group_booking = current_user.group_bookings.build(group_booking_params)
          authorize! :create, @group_booking

          if @group_booking.save
            render json: { group_booking: GroupBookingSerializer.new(@group_booking).as_json }, status: :created
          else
            render json: { errors: @group_booking.errors.full_messages }, status: :unprocessable_entity
          end
        end

        def update
          authorize! :update, @group_booking

          if @group_booking.update(group_booking_params)
            render json: { group_booking: GroupBookingSerializer.new(@group_booking).as_json }
          else
            render json: { errors: @group_booking.errors.full_messages }, status: :unprocessable_entity
          end
        end

        def destroy
          authorize! :destroy, @group_booking
          @group_booking.destroy
          head :no_content
        end

        def confirm
          authorize! :update, @group_booking
          @group_booking.confirm!
          render json: { group_booking: GroupBookingSerializer.new(@group_booking).as_json }
        end

        def check_in
          authorize! :update, @group_booking
          @group_booking.check_in!
          render json: { group_booking: GroupBookingSerializer.new(@group_booking).as_json }
        end

        def check_out
          authorize! :update, @group_booking
          @group_booking.check_out!
          render json: { group_booking: GroupBookingSerializer.new(@group_booking).as_json }
        end

        private

        def set_group_booking
          @group_booking = GroupBooking.find(params[:id])
        end

        def group_booking_params
          params.require(:group_booking).permit(:group_name, :contact_name, :contact_email, :contact_phone,
                                                :total_sites, :total_guests, :check_in_date, :check_out_date,
                                                :special_requests, reservation_ids: [])
        end
      end
    end
  end
end
