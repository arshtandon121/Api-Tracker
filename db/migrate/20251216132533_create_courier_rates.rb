class CreateCourierRates < ActiveRecord::Migration[8.1]
  def change
    create_table :courier_rates do |t|
      t.references :rate_snapshot, null: false, foreign_key: true
      t.string :courier_name
      t.string :service_name
      t.decimal :total_charge, precision: 10, scale: 2
      t.string :currency
      t.integer :min_delivery_time
      t.integer :max_delivery_time

      t.timestamps
    end
  end
end
