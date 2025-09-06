class MealCard < ApplicationRecord
  belongs_to :user

  has_many :meal_logs, dependent: :destroy

  validates :meal_type, presence: true
  validates :protein, :fat, :carbohydrates, :calories, numericality: true
end
