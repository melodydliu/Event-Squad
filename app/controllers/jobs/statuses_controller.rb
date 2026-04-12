class Jobs::StatusesController < ApplicationController
  before_action :set_job
  before_action :authorize_owner!

  def update
    case params[:status]
    when "filled"
      @job.mark_filled!
    when "completed"
      @job.mark_completed!
    when "cancelled"
      @job.mark_cancelled!
    else
      redirect_to @job, alert: "Invalid status." and return
    end

    redirect_to @job, notice: "Job marked as #{params[:status]}."
  end

  private

  def set_job
    @job = Job.find(params[:job_id])
  end

  def authorize_owner!
    redirect_to @job, alert: "Not authorized." unless @job.user == current_user
  end
end
