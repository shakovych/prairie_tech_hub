class AddStripeFieldsToOrders < ActiveRecord::Migration[7.2]
  def change
    unless column_exists?(:orders, :stripe_payment_id)
      add_column :orders, :stripe_payment_id, :string
    end

    unless column_exists?(:orders, :stripe_customer_id)
      add_column :orders, :stripe_customer_id, :string
    end

    unless column_exists?(:orders, :stripe_session_id)
      add_column :orders, :stripe_session_id, :string
    end
  end
end
