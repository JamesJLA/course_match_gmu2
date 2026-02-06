class HomeController < ApplicationController
  def index
    @featured_courses = Course.includes(:professor).order(:code).limit(6)
  end
end
