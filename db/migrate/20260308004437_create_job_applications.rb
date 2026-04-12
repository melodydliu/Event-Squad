class CreateJobApplications < ActiveRecord::Migration[8.1]
  def change
    create_table :job_applications do |t|
      t.references :job, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.string :status, null: false, default: "pending"
      t.text :message

      t.timestamps
    end

    add_index :job_applications, [ :job_id, :user_id ], unique: true
    add_index :job_applications, :status
  end
end
