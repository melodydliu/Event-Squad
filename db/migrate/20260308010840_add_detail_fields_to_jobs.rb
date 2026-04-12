class AddDetailFieldsToJobs < ActiveRecord::Migration[8.1]
  def change
    add_column :jobs, :start_time, :time
    add_column :jobs, :end_time, :time
    add_column :jobs, :pay_type, :string, default: "hourly", null: false
    add_column :jobs, :experience_level_required, :string
    add_column :jobs, :tools_required, :text
    add_column :jobs, :dress_code, :string
    add_column :jobs, :parking_notes, :text
    add_column :jobs, :special_instructions, :text
    add_column :jobs, :filled_at, :datetime
    add_column :jobs, :cancelled_at, :datetime
  end
end
