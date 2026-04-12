class BillingsController < ApplicationController
  def show
    @jobs = current_user.posted_jobs.order(created_at: :desc)
  end
end
