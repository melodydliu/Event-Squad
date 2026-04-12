class AddExtendedProfileToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :years_experience, :integer
    add_column :users, :instagram_handle, :string
    add_column :users, :website_url, :string
  end
end
