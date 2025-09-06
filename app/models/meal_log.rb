class MealLog < ApplicationRecord
  belongs_to :user
  belongs_to :meal_card

  has_many :recommend_recipes, dependent: :destroy 
end
