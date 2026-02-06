class CoursesController < ApplicationController
  PER_PAGE = 50
  before_action :require_login!, only: %i[new create]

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

  def new
    @course = Course.new
    @professors = Professor.order(:name)
    @new_professor_name = ""
    @new_professor_department = ""
  end

  def create
    @course = Course.new(course_params)
    @course.professor = resolve_professor
    @professors = Professor.order(:name)
    course_data = params.fetch(:course, {})
    @new_professor_name = course_data[:new_professor_name].to_s.strip
    @new_professor_department = course_data[:new_professor_department].to_s.strip

    if @course.professor.present? && @course.save
      redirect_to course_path(@course), notice: "Course added to the catalog."
    else
      @course.errors.add(:professor, "must be selected or created") if @course.professor.blank?
      render :new, status: :unprocessable_entity
    end
  end

  private

  def course_params
    params.require(:course).permit(:code, :title, :description)
  end

  def resolve_professor
    course_data = params.fetch(:course, {})
    new_professor_name = course_data[:new_professor_name].to_s.strip
    new_professor_department = course_data[:new_professor_department].to_s.strip
    selected_professor_id = course_data[:professor_id].to_s.strip

    if new_professor_name.present?
      Professor.find_or_create_by!(name: new_professor_name) do |professor|
        professor.department = new_professor_department.presence
      end
    elsif selected_professor_id.present?
      Professor.find_by(id: selected_professor_id)
    end
  end
end
