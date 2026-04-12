class CreateUserPaymentMethods < ActiveRecord::Migration[8.1]
  def change
    create_table :user_payment_methods do |t|
      t.references :user, null: false, foreign_key: true
      t.string :provider, null: false
      t.string :account_handle, null: false
      t.string :account_name
      t.boolean :is_default, default: false, null: false

      t.timestamps
    end
  end
end
