class CreateRecommendRecipes < ActiveRecord::Migration[8.0]
  def change
    create_table :recommend_recipes do |t|
      t.references :user, null: false, foreign_key: true
      t.references :meal_log, null: false, foreign_key: true
      t.string :title
      t.integer :api_recipe_id
      t.float :calories
      t.float :protein
      t.float :fat
      t.float :carbohydrates
      t.text :image_url
      t.text :instructions
      t.datetime :fetched_at

      t.timestamps
    end
  end
end
