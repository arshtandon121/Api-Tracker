class CreateApiTokens < ActiveRecord::Migration[8.1]
  def change
    create_table :api_tokens do |t|
      t.string :name
      t.string :token

      t.timestamps
    end
  end
end
