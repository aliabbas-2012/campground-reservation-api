class CategorySerializer < ActiveModel::Serializer
  attributes :id, :name, :description, :is_active, :position
  belongs_to :parent, serializer: CategorySerializer, optional: true
  has_many :children, serializer: CategorySerializer
end

