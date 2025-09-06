class MealLogsController < ApplicationController
  def index
    @meal_logs = current_user.meal_logs.includes(:meal_card).order(eaten_at: :desc)
  end

  def show
     @meal_log = current_user.meal_logs.find(params[:id])
  end

  def new
    @meal_log = current_user.meal_logs.new
    @meal_cards = current_user.meal_cards
  end

  def create
    @meal_log = current_user.meal_logs.new(meal_log_params)
    if @meal_log.save
      # RecipeRecommender.new(current_user).recommend
      redirect_to meal_logs_path, notice: "Meal logged and recipes recommended!"
    else
      render :new
    end
  end

  def quick_create
    meal_card = MealCard.find(params[:id])
    @meal_log = MealLog.new(
      meal_card: meal_card,
      user: current_user,
      eaten_at: Time.current
    )

    save_and_redirect(@meal_log)
  end

  private

  def save_and_redirect(log)
    if log.save
      redirect_to meal_logs_path, notice: "Meal logged successfully!"
    else
      redirect_back fallback_location: meal_cards_path, alert: "Failed to log meal."
    end
  end


  def meal_log_params
    params.require(:meal_log).permit(:meal_card_id, :eaten_at)
  end
end
