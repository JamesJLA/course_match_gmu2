class User < ApplicationRecord
  has_secure_password

  has_one :schedule, dependent: :destroy
  has_many :course_reviews, dependent: :destroy
  has_many :schedule_reviews, dependent: :destroy

  validates :name, presence: true
  validates :email, presence: true, uniqueness: { case_sensitive: false }

  after_create :ensure_schedule!
  before_validation :normalize_email

  def display_name
    name.presence || email
  end

  private

  def ensure_schedule!
    create_schedule!(title: "Current Schedule")
  end

  def normalize_email
    self.email = email.to_s.downcase.strip
  end
end
