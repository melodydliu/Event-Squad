class AddZipCodeAndOptionalPayToJobs < ActiveRecord::Migration[8.1]
  def change
    add_column :jobs, :zip_code, :string
    change_column_null :jobs, :pay_rate, true
  end
end
