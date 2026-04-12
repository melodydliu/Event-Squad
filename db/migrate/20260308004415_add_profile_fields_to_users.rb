class AddProfileFieldsToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :first_name, :string, null: false, default: ""
    add_column :users, :last_name, :string, null: false, default: ""
    add_column :users, :role, :string, null: false, default: "professional"
    add_column :users, :bio, :text
    add_column :users, :city, :string
    add_column :users, :state, :string
    add_column :users, :phone, :string

    add_index :users, :role
  end
end
