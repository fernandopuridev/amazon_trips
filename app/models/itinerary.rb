class Itinerary < ApplicationRecord
  has_many :days, -> { order(:position) }, dependent: :destroy

  validates :title, presence: true

  after_create_commit -> { broadcast_prepend_to "itineraries" }
end
