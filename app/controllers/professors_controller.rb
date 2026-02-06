class ProfessorsController < ApplicationController
  def index
    @professors = Professor.order(:name)
  end

  def show
    @professor = Professor.includes(:courses).find(params[:id])
  end
end
