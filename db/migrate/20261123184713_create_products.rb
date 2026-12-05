class CreateProducts < ActiveRecord::Migration[7.2]
  def change
    create_table :products do |t|
      t.references :category,
                   null: false,
                   foreign_key: true

      t.string :name,
               null: false

      t.string :slug

      t.text :description

      t.decimal :price,
                precision: 10,
                scale: 2

      t.integer :stock_quantity,
                default: 0

      t.boolean :on_sale,
                default: false

      t.boolean :featured,
                default: false

      t.boolean :active,
                default: true

      t.timestamps
    end

    add_index :products,
              :slug,
              unique: true

    add_index :products,
              :name
  end
end
