class Course < ApplicationRecord
  belongs_to :professor
  has_many :schedule_items, dependent: :destroy
  has_many :schedules, through: :schedule_items
  has_many :course_reviews, dependent: :destroy

  validates :code, presence: true, uniqueness: true
  validates :title, presence: true

  def display_name
    "#{code} — #{title}"
  end
end
