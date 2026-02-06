class SessionsController < ApplicationController
  def new
    redirect_to root_path, notice: "You are already signed in." if logged_in?
  end

  def create
    user = User.find_by(email: params[:email].to_s.downcase.strip)
    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to user_path(user), notice: "Welcome back, #{user.display_name}."
    else
      flash.now[:alert] = "Email or password was incorrect."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to root_path, notice: "Signed out."
  end
end
