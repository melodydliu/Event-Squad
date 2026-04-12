class AddTimestampsToJobApplications < ActiveRecord::Migration[8.1]
  def change
    add_column :job_applications, :applied_at, :datetime
    add_column :job_applications, :selected_at, :datetime
    add_column :job_applications, :accepted_at, :datetime
    add_column :job_applications, :rejected_at, :datetime
    add_column :job_applications, :withdrawn_at, :datetime
    add_column :job_applications, :completed_at, :datetime
  end
end
