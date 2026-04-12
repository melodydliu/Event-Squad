class ReplacePaymentMethodsWithAcceptedPayments < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :accepted_payments, :json, default: []
    drop_table :user_payment_methods do |t|
      t.string :account_handle, null: false
      t.string :account_name
      t.datetime :created_at, null: false
      t.boolean :is_default, default: false, null: false
      t.string :provider, null: false
      t.datetime :updated_at, null: false
      t.integer :user_id, null: false
      t.index [:user_id], name: "index_user_payment_methods_on_user_id"
    end
  end
end
