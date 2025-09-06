class User < ApplicationRecord
  has_secure_password
  validates :username, :email, presence: true, uniqueness: true

  has_many :meal_cards
  has_many :meal_logs
  has_many :recommended_recipes
  has_many :fitness_logs
end