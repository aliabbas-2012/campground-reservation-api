module Api
  module V1
    module Client
      class ProductsController < BaseController
        def index
          products = Product.where(is_active: true).includes(:category)
          products = products.where(category_id: params[:category_id]) if params[:category_id].present?
          render json: { products: products.map { |p| ProductSerializer.new(p).as_json } }
        end

        def show
          product = Product.find(params[:id])
          render json: { product: ProductSerializer.new(product).as_json }
        end

        def availability
          product = Product.find(params[:id])
          
          # Get all active reservations for this product (excluding cancelled and checked_out)
          active_reservations = Reservation
            .where(product_id: product.id)
            .where.not(status: %w[cancelled checked_out])
          
          # Extract all unavailable dates
          unavailable_dates = []
          active_reservations.each do |reservation|
            check_in = Date.parse(reservation.check_in_date.to_s)
            check_out = Date.parse(reservation.check_out_date.to_s)
            # Generate all dates in the range (excluding check-out date as it's available)
            (check_in...check_out).each do |date|
              unavailable_dates << date.to_s
            end
          end
          
          render json: { 
            product_id: product.id,
            unavailable_dates: unavailable_dates.uniq.sort
          }
        end
      end
    end
  end
end
