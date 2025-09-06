class CreateMealCards < ActiveRecord::Migration[8.0]
  def change
    create_table :meal_cards do |t|
      t.string :meal_type
      t.float :protein
      t.float :fat
      t.float :carbohydrates
      t.float :calories
      t.text :notes
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
