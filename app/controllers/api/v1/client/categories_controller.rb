module Api
  module V1
    module Client
      class CategoriesController < BaseController
        def index
          categories = Category.where(is_active: true).includes(:children, :parent)
          render json: { categories: categories.map { |c| CategorySerializer.new(c).as_json } }
        end
      end
    end
  end
end
