class ActivitiesController < ApplicationController
  def show
    @day = Day.find(params[:day_id])
    @activity = @day.activities.find(params[:id])

    render partial: "activities/activity", locals: { activity: @activity }
  end

  def create
    @day = Day.find(params[:day_id])
    @activity = @day.activities.build(activity_params)

    if @activity.save
      respond_to do |format|
        format.html { redirect_to itinerary_path(@day.itinerary) }
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            "new_activity_form_day_#{@day.id}",
            partial: "activities/new_form",
            locals: { day: @day, activity: Activity.new(day: @day) }
          )
        end
      end
    else
      respond_to do |format|
        format.html { redirect_to itinerary_path(@day.itinerary), alert: @activity.errors.full_messages.to_sentence }
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            "new_activity_form_day_#{@day.id}",
            partial: "activities/new_form",
            locals: { day: @day, activity: @activity }
          ), status: :unprocessable_entity
        end
      end
    end
  end

  def edit
    @day = Day.find(params[:day_id])
    @activity = @day.activities.find(params[:id])

    render partial: "activities/form_card", locals: { activity: @activity }
  end

  def update
    @day = Day.find(params[:day_id])
    @activity = @day.activities.find(params[:id])

    if @activity.update(activity_params)
      respond_to do |format|
        format.html { redirect_to itinerary_path(@day.itinerary) }
        format.turbo_stream { head :ok }
      end
    else
      respond_to do |format|
        format.html { redirect_to itinerary_path(@day.itinerary), alert: @activity.errors.full_messages.to_sentence }
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            @activity,
            partial: "activities/form_card",
            locals: { activity: @activity }
          ), status: :unprocessable_entity
        end
      end
    end
  end

  def destroy
    @day = Day.find(params[:day_id])
    @activity = @day.activities.find(params[:id])
    @activity.destroy!

    respond_to do |format|
      format.html { redirect_to itinerary_path(@day.itinerary) }
      format.turbo_stream { head :ok }
    end
  end

  private

  def activity_params
    params.require(:activity).permit(:name, :price)
  end
end
