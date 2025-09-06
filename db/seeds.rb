# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# db/seeds.rb
user = User.create!(username: "Test User", email: "test@example.com", password: "password", password_confirmation: "password")

card = user.meal_cards.create(
  meal_type: "Lunch",
  protein: 30,
  fat: 15,
  carbohydrates: 40,
  calories: 500,
  notes: "Grilled chicken with rice"
)

log = user.meal_logs.create!(meal_card: card, eaten_at: Time.current)

user.fitness_logs.create!(
  activity_type: "Running",
  duration_minutes: 30,
  met_value: 9.8,
  calories_burned: 350,
  performed_at: Time.current
)
