class UsersController < ApplicationController
  before_action :require_login!, only: :show

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    @user.email = @user.email.to_s.downcase.strip
    if @user.save
      session[:user_id] = @user.id
      redirect_to user_path(@user), notice: "Account created. Welcome to Course Match."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @user = User.includes(schedule: [:courses, :schedule_reviews]).find(params[:id])
    @schedule = @user.schedule
    @schedule_reviews = @schedule.schedule_reviews.includes(:user).order(created_at: :desc)
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation)
  end
end
