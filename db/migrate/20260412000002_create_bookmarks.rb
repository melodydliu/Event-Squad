class CreateBookmarks < ActiveRecord::Migration[8.1]
  def change
    create_table :bookmarks do |t|
      t.integer :user_id, null: false
      t.integer :job_id, null: false
      t.timestamps
    end

    add_index :bookmarks, [ :user_id, :job_id ], unique: true
    add_index :bookmarks, :user_id
    add_index :bookmarks, :job_id
    add_foreign_key :bookmarks, :users
    add_foreign_key :bookmarks, :jobs
  end
end
