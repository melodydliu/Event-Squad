class ChangeJobTypeToJobTypes < ActiveRecord::Migration[8.1]
  def change
    remove_index :jobs, :job_type
    remove_column :jobs, :job_type, :string
    add_column :jobs, :job_types, :json, default: [], null: false
  end
end
