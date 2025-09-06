class RecommendRecipe < ApplicationRecord
  belongs_to :user
  belongs_to :meal_log
end
