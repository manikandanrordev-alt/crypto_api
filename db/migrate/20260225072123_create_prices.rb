class CreatePrices < ActiveRecord::Migration[7.1]
  def change
    create_table :prices do |t|
      t.string :symbol
      t.decimal :value
      t.datetime :last_fetched_at

      t.timestamps
    end
    add_index :prices, :symbol
  end
end
