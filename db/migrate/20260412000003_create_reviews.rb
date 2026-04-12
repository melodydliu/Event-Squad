class CreateReviews < ActiveRecord::Migration[8.1]
  def change
    create_table :reviews do |t|
      t.integer :reviewer_id, null: false
      t.integer :reviewee_id, null: false
      t.integer :job_id, null: false
      t.integer :rating, null: false
      t.text :body
      t.timestamps
    end

    add_index :reviews, [ :reviewer_id, :job_id, :reviewee_id ], unique: true
    add_index :reviews, :reviewer_id
    add_index :reviews, :reviewee_id
    add_index :reviews, :job_id
    add_foreign_key :reviews, :users, column: :reviewer_id
    add_foreign_key :reviews, :users, column: :reviewee_id
    add_foreign_key :reviews, :jobs
  end
end
