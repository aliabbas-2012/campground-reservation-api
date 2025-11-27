module Api
  module V1
    module Client
      class ReservationsController < BaseController
        before_action :set_reservation, only: [:show, :update, :destroy, :confirm, :check_in, :check_out]

        def index
          reservations = Reservation.includes(:product, :user).order(created_at: :desc)
          reservations = reservations.where(status: params[:status]) if params[:status].present?
          reservations = reservations.where("guest_name ILIKE ? OR reservation_number ILIKE ?",
                                            "%#{params[:q]}%", "%#{params[:q]}%") if params[:q].present?

          authorize! :read, Reservation
          render json: { reservations: reservations.map { |r| ReservationSerializer.new(r).as_json } }
        end

        def show
          authorize! :read, @reservation
          render json: { reservation: ReservationSerializer.new(@reservation).as_json }
        end

        def create
          @reservation = current_user.reservations.build(reservation_params)
          authorize! :create, @reservation

          if @reservation.save
            render json: { reservation: ReservationSerializer.new(@reservation).as_json }, status: :created
          else
            render json: { errors: @reservation.errors.full_messages }, status: :unprocessable_entity
          end
        end

        def update
          authorize! :update, @reservation

          if @reservation.update(reservation_params)
            render json: { reservation: ReservationSerializer.new(@reservation).as_json }
          else
            render json: { errors: @reservation.errors.full_messages }, status: :unprocessable_entity
          end
        end

        def destroy
          authorize! :destroy, @reservation
          @reservation.destroy
          head :no_content
        end

        def confirm
          authorize! :update, @reservation
          @reservation.confirm!
          render json: { reservation: ReservationSerializer.new(@reservation).as_json }
        end

        def check_in
          authorize! :update, @reservation
          @reservation.check_in!
          render json: { reservation: ReservationSerializer.new(@reservation).as_json }
        end

        def check_out
          authorize! :update, @reservation
          @reservation.check_out!
          render json: { reservation: ReservationSerializer.new(@reservation).as_json }
        end

        private

        def set_reservation
          @reservation = Reservation.find(params[:id])
        end

        def reservation_params
          params.require(:reservation).permit(:product_id, :guest_name, :email, :phone,
                                              :number_of_guests, :check_in_date, :check_out_date,
                                              :special_requests, :payment_method)
        end
      end
    end
  end
end
