class ScheduleReview < ApplicationRecord
  belongs_to :user
  belongs_to :schedule

  validates :rating, inclusion: { in: 1..5 }
  validates :comment, presence: true
end
