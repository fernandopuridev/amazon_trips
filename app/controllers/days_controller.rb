class DaysController < ApplicationController
  def create
    itinerary = Itinerary.find(params[:itinerary_id])
    @day = itinerary.with_lock do
      itinerary.days.create!
    end

    respond_to do |format|
      format.html { redirect_to itinerary }
      format.turbo_stream { head :ok }
    end
  end

  def move_up
    itinerary = Itinerary.find(params[:itinerary_id])
    day = itinerary.days.find(params[:id])
    day.move_higher!

    respond_to do |format|
      format.html { redirect_to itinerary }
      format.turbo_stream { head :ok }
    end
  end

  def move_down
    itinerary = Itinerary.find(params[:itinerary_id])
    day = itinerary.days.find(params[:id])
    day.move_lower!

    respond_to do |format|
      format.html { redirect_to itinerary }
      format.turbo_stream { head :ok }
    end
  end
end
