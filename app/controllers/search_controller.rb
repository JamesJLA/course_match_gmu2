class SearchController < ApplicationController
  def index
    @query = params[:q].to_s.strip
    return if @query.blank?

    term = "%#{@query.downcase}%"
    @users = User.where("lower(name) LIKE ? OR lower(email) LIKE ?", term, term).order(:name)
    @professors = Professor.where("lower(name) LIKE ?", term).order(:name)
    @courses = Course.where("lower(code) LIKE ? OR lower(title) LIKE ?", term, term).order(:code)
  end
end
