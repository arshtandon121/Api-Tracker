class CreateScenarios < ActiveRecord::Migration[8.1]
  def change
    create_table :scenarios do |t|
      t.string :name
      t.references :origin_address, null: false, foreign_key: { to_table: :addresses }
      t.references :destination_address, null: false, foreign_key: { to_table: :addresses }

      t.timestamps
    end
  end
end
