class SchedulesController < ApplicationController
  def show
    @schedule = Schedule.includes(:user, :courses, schedule_reviews: :user).find(params[:id])
    @schedule_reviews = @schedule.schedule_reviews.order(created_at: :desc)
    @schedule_review = ScheduleReview.new
    @can_edit = logged_in? && current_user.id == @schedule.user_id
    @course_options = Course.order(:code)
  end
end
