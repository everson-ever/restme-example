class Product < ApplicationRecord
  FILTERABLE_FIELDS = %i[name description created_at].freeze

  SORTABLE_FIELDS = %i[name created_at].freeze

  validates :name, :description, presence: true
end
