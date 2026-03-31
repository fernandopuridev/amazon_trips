class Activity < ApplicationRecord
  belongs_to :day

  validates :name, presence: true
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }

  after_create_commit :broadcast_activity_updates
  after_update_commit -> { broadcast_replace_to [day, :activities] }
  after_destroy_commit :broadcast_activity_removal

  private

  def broadcast_activity_updates
    broadcast_append_to [day, :activities], target: "activities_day_#{day.id}"
    broadcast_remove_to [day, :activities], target: "empty_activity_state_day_#{day.id}"
  end

  def broadcast_activity_removal
    broadcast_remove_to [day, :activities]
    return unless day.activities.reload.empty?

    broadcast_append_to [day, :activities], target: "activities_day_#{day.id}", html: ApplicationController.render(
      partial: "activities/empty_state",
      locals: { day: day }
    )
  end
end
