class CreateRateSnapshots < ActiveRecord::Migration[8.1]
  def change
    create_table :rate_snapshots do |t|
      t.string :scenario_name

      t.timestamps
    end
  end
end
