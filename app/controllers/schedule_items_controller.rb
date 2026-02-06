class ScheduleItemsController < ApplicationController
  before_action :require_login!

  def create
    schedule = current_user.schedule
    schedule_item = schedule.schedule_items.new(schedule_item_params)
    if schedule_item.save
      redirect_to schedule_path(schedule), notice: "Course added to your schedule."
    else
      redirect_to schedule_path(schedule), alert: schedule_item.errors.full_messages.to_sentence
    end
  end

  def destroy
    schedule_item = current_user.schedule.schedule_items.find(params[:id])
    schedule_item.destroy
    redirect_to schedule_path(current_user.schedule), notice: "Course removed."
  end

  private

  def schedule_item_params
    params.require(:schedule_item).permit(:course_id)
  end
end
