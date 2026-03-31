class CreateDays < ActiveRecord::Migration[8.1]
  def change
    create_table :days do |t|
      t.references :itinerary, null: false, foreign_key: true
      t.integer :position, null: false

      t.timestamps
    end

    add_index :days, [:itinerary_id, :position], unique: true
  end
end
