class DashboardsController < ApplicationController
  def show
    @draft_jobs = current_user.posted_jobs.drafts.recent
    @posted_jobs = current_user.posted_jobs.published.recent.includes(:job_applications)
    @applications = current_user.job_applications.includes(:job).order(created_at: :desc)
    @saved_jobs = current_user.saved_jobs.open_jobs.upcoming.includes(:user)
  end
end
