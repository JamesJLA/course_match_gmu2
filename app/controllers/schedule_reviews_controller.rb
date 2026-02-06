class ScheduleReviewsController < ApplicationController
  before_action :require_login!

  def create
    schedule = Schedule.find(params[:schedule_id])
    review = schedule.schedule_reviews.new(schedule_review_params.merge(user: current_user))
    if review.save
      redirect_to schedule_path(schedule), notice: "Schedule review posted."
    else
      redirect_to schedule_path(schedule), alert: review.errors.full_messages.to_sentence
    end
  end

  private

  def schedule_review_params
    params.require(:schedule_review).permit(:rating, :comment)
  end
end
