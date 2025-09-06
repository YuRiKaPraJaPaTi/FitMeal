class RecommendRecipesController < ApplicationController
  def index
  end

  def recommend

    meal_log = MealLog.find(params[:meal_log_id])

    response = Faraday.get("https://api.spoonacular.com/recipes/findByNutrients", {
    apiKey: ENV['SPOONACULAR_API_KEY'],
    minCalories: meal_log.meal_card.calories - 100,
    maxCalories: meal_log.meal_card.calories + 100,
    minProtein:  meal_log.meal_card.protein - 10,
    maxProtein:  meal_log.meal_card.protein + 10,
    minFat:      meal_log.meal_card.fat - 5,
    maxFat:      meal_log.meal_card.fat + 5,
    minCarbs:    meal_log.meal_card.carbohydrates - 10,
    maxCarbs:    meal_log.meal_card.carbohydrates + 10,

    number: 5
    })

    if response.success?
      @recipes = JSON.parse(response.body)
    else
      @recipes = []
      flash.now[:alert] = "API request failed."
    end

    respond_to do |format|
      format.turbo_stream { render turbo_stream: turbo_stream.replace('recipes', partial: 'recommend_recipes/recipe_list', locals: { recipes: @recipes }) }
      # format.html { render :show } 
    end

  end
end 
