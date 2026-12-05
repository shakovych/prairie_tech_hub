class AddCustomerFieldsToUsers < ActiveRecord::Migration[7.2]
  def change
    add_column :users, :first_name, :string
    add_column :users, :last_name, :string
    add_column :users, :phone, :string
    add_column :users, :address, :string
    add_column :users, :city, :string
    add_column :users, :postal_code, :string

    add_column :users,
               :admin,
               :boolean,
               default: false

    add_reference :users,
                  :province,
                  foreign_key: true
  end
end
