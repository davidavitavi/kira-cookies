class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.string :customer_name
      t.string :phone
      t.integer :fulfillment
      t.text :address
      t.date :ready_on
      t.integer :status
      t.integer :payment_method
      t.string :payment_reference
      t.integer :total_cents
      t.text :notes

      t.timestamps
    end
  end
end
