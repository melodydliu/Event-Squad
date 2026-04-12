class Jobs::BookmarksController < ApplicationController
  def create
    @job = Job.find(params[:job_id])
    current_user.bookmarks.find_or_create_by!(job: @job)
    redirect_back(fallback_location: @job)
  end

  def destroy
    @job = Job.find(params[:job_id])
    current_user.bookmarks.find_by(job: @job)&.destroy
    redirect_back(fallback_location: @job)
  end
end
