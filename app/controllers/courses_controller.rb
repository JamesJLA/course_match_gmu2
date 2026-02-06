class CoursesController < ApplicationController
  PER_PAGE = 50

  def index
    @query = params[:q].to_s.strip
    scope = Course.left_joins(:professor).includes(:professor).order(:code)

    if @query.present?
      term = "%#{@query.downcase}%"
      scope = scope.where(
        "lower(courses.code) LIKE ? OR lower(courses.title) LIKE ? OR lower(professors.name) LIKE ?",
        term, term, term
      )
    end

    @total = scope.count
    @page = params[:page].to_i
    @page = 1 if @page < 1
    @pages = (@total.to_f / PER_PAGE).ceil
    @page = @pages if @pages.positive? && @page > @pages
    @courses = scope.limit(PER_PAGE).offset((@page - 1) * PER_PAGE)
  end

  def show
    @course = Course.includes(:professor, course_reviews: :user).find(params[:id])
    @course_reviews = @course.course_reviews.order(created_at: :desc)
    @course_review = CourseReview.new
  end
end
