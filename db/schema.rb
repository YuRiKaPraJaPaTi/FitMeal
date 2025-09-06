# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2025_06_23_071338) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "fitness_logs", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "activity_type"
    t.integer "duration_minutes"
    t.float "met_value"
    t.float "calories_burned"
    t.datetime "performed_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_fitness_logs_on_user_id"
  end

  create_table "meal_cards", force: :cascade do |t|
    t.string "meal_type"
    t.float "protein"
    t.float "fat"
    t.float "carbohydrates"
    t.float "calories"
    t.text "notes"
    t.bigint "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_meal_cards_on_user_id"
  end

  create_table "meal_logs", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "meal_card_id", null: false
    t.datetime "eaten_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["meal_card_id"], name: "index_meal_logs_on_meal_card_id"
    t.index ["user_id"], name: "index_meal_logs_on_user_id"
  end

  create_table "recommend_recipes", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "meal_log_id", null: false
    t.string "title"
    t.integer "api_recipe_id"
    t.float "calories"
    t.float "protein"
    t.float "fat"
    t.float "carbohydrates"
    t.text "image_url"
    t.text "instructions"
    t.datetime "fetched_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["meal_log_id"], name: "index_recommend_recipes_on_meal_log_id"
    t.index ["user_id"], name: "index_recommend_recipes_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email"
    t.string "password_digest"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "username"
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  add_foreign_key "fitness_logs", "users"
  add_foreign_key "meal_cards", "users"
  add_foreign_key "meal_logs", "meal_cards"
  add_foreign_key "meal_logs", "users"
  add_foreign_key "recommend_recipes", "meal_logs"
  add_foreign_key "recommend_recipes", "users"
end
