class CreateFitnessLogs < ActiveRecord::Migration[8.0]
  def change
    create_table :fitness_logs do |t|
      t.references :user, null: false, foreign_key: true
      t.string :activity_type
      t.integer :duration_minutes
      t.float :met_value
      t.float :calories_burned
      t.datetime :performed_at

      t.timestamps
    end
  end
end
