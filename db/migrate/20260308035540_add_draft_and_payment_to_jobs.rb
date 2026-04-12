class AddDraftAndPaymentToJobs < ActiveRecord::Migration[8.1]
  def change
    change_column_default :jobs, :status, from: "open", to: "draft"
    add_column :jobs, :paid_at, :datetime
    add_column :jobs, :published_at, :datetime
    add_column :jobs, :stripe_checkout_session_id, :string
  end
end
