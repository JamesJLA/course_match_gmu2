class ScheduleItem < ApplicationRecord
  belongs_to :schedule
  belongs_to :course

  validates :course_id, uniqueness: { scope: :schedule_id }
end
