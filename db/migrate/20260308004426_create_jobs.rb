class CreateJobs < ActiveRecord::Migration[8.1]
  def change
    create_table :jobs do |t|
      t.string :title, null: false
      t.text :description, null: false
      t.string :job_type, null: false
      t.string :location, null: false
      t.string :city, null: false
      t.string :state, null: false
      t.datetime :event_date, null: false
      t.decimal :pay_rate, precision: 8, scale: 2, null: false
      t.decimal :hours_estimate, precision: 5, scale: 1
      t.integer :workers_needed, null: false, default: 1
      t.string :status, null: false, default: "open"
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end

    add_index :jobs, :status
    add_index :jobs, :job_type
    add_index :jobs, :event_date
  end
end
