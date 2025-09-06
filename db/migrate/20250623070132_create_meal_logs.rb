class CreateMealLogs < ActiveRecord::Migration[8.0]
  def change
    create_table :meal_logs do |t|
      t.references :user, null: false, foreign_key: true
      t.references :meal_card, null: false, foreign_key: true
      t.datetime :eaten_at

      t.timestamps
    end
  end
end
