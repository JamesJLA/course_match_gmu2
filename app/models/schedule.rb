class Schedule < ApplicationRecord
  belongs_to :user
  has_many :schedule_items, dependent: :destroy
  has_many :courses, through: :schedule_items
  has_many :schedule_reviews, dependent: :destroy

  validates :title, presence: true
end
