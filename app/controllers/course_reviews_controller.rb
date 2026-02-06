class CourseReviewsController < ApplicationController
  before_action :require_login!

  def create
    course = Course.find(params[:course_id])
    review = course.course_reviews.new(course_review_params.merge(user: current_user))
    if review.save
      redirect_to course_path(course), notice: "Thanks for sharing your course experience."
    else
      redirect_to course_path(course), alert: review.errors.full_messages.to_sentence
    end
  end

  private

  def course_review_params
    params.require(:course_review).permit(:rating, :comment)
  end
end
