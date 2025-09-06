class MealCardsController < ApplicationController

  before_action :set_meal_card, only: [:edit, :update, :destroy]

  def index
    # @meal_cards = MealCard.all
    @meal_cards = current_user.meal_cards 
    
  end

  def show
    @meal_card = MealCard.find(params[:id])
  end

  def new
    @meal_card = current_user.meal_cards.new
  end

  def create
    @meal_card = current_user.meal_cards.new(meal_card_params)

    if @meal_card.save
      redirect_to meal_card_path(@meal_card), notice: " meal card added"
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @meal_card.update(meal_card_params)
      redirect_to @meal_card, notice: "Updated"
    else
      render :edit
    end
  end

  def destroy
    @meal_card = MealCard.find(params[:id])
    @meal_card.destroy
    redirect_to meal_cards_path, notice: "Deleted"
  end

  private

  def set_meal_card
    @meal_card = current_user.meal_cards.find(params[:id])
  end

  def meal_card_params
    params.require(:meal_card).permit(:meal_type, :protein, :fat, :carbohydrates, :calories, :notes)
  end
end
