class CreateActivities < ActiveRecord::Migration[8.1]
  def change
    create_table :activities do |t|
      t.references :day, null: false, foreign_key: true
      t.string :name
      t.decimal :price
      t.text :description

      t.timestamps
    end
  end
end
