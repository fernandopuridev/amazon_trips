class ItinerariesController < ApplicationController
  def index
    @itineraries = Itinerary.order(created_at: :desc)
  end

  def new
    @itinerary = Itinerary.new
  end

  def create
    @itinerary = Itinerary.new(itinerary_params)

    if @itinerary.save
      respond_to do |format|
        format.html { redirect_to itinerary_path(@itinerary), status: :see_other }
        format.turbo_stream { redirect_to itinerary_path(@itinerary), status: :see_other }
      end
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @itinerary = Itinerary.includes(days: :activities).find(params[:id])
  end

  private

  def itinerary_params
    params.require(:itinerary).permit(:title)
  end
end
