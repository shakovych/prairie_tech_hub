class AddIndexesForPerformance < ActiveRecord::Migration[7.2]
  def change
    add_index :products, :active
    add_index :products, :featured
    add_index :products, :on_sale if column_exists?(:products, :on_sale)
    add_index :orders, :status
    add_index :orders, :created_at
  end
end
