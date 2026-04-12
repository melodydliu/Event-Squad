class UsersController < ApplicationController
  allow_unauthenticated_access
  before_action :resume_session

  def show
    @user = User.find(params[:id])
    @posted_jobs = @user.posted_jobs.published.upcoming.limit(5) if @user.business?
  end
end
