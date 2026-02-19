class CreateSkuStates < ActiveRecord::Migration[8.1]
  def change
    create_table :sku_states do |t|
      t.string :sku
      t.string :week
      t.integer :total_quantity

      t.timestamps
    end
  end
end
