class Day < ApplicationRecord
  belongs_to :itinerary
  has_many :activities, dependent: :destroy

  before_validation :set_position, on: :create

  validates :position, presence: true
  validates :position, uniqueness: { scope: :itinerary_id }

  after_create_commit :broadcast_days_list

  def move_higher!
    move_to_position(position - 1)
  end

  def move_lower!
    move_to_position(position + 1)
  end

  private

  def move_to_position(new_position)
    itinerary.with_lock do
      sibling = itinerary.days.find_by(position: new_position)
      return unless sibling
      current_position = position

      transaction do
        update_column(:position, 0)
        sibling.update_column(:position, current_position)
        update_column(:position, new_position)
      end
    end

    broadcast_days_list
  end

  def broadcast_days_list
    broadcast_replace_to [itinerary, :days],
      target: "days_itinerary_#{itinerary.id}",
      partial: "days/list",
      locals: { itinerary: itinerary.reload }
  end

  def set_position
    return if position.present? || itinerary.blank?

    max_position = itinerary.days.maximum(:position) || 0
    self.position = max_position + 1
  end
end
