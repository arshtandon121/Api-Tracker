class CreateAddresses < ActiveRecord::Migration[8.1]
  def change
    create_table :addresses do |t|
      t.string :nickname
      t.string :line_1
      t.string :line_2
      t.string :state
      t.string :city
      t.string :postal_code
      t.string :country_alpha2
      t.string :company_name
      t.string :contact_name
      t.string :contact_phone
      t.string :email

      t.timestamps
    end
  end
end
