class JobApplicationsController < ApplicationController
  before_action :set_job
  before_action :set_job_application, only: [ :accept, :reject, :destroy ]

  def create
    @job_application = @job.job_applications.build(job_application_params)
    @job_application.user = current_user

    if @job_application.save
      UserMailer.application_submitted(@job_application).deliver_later
      redirect_to @job, notice: "Application submitted!"
    else
      redirect_to @job, alert: @job_application.errors.full_messages.to_sentence
    end
  end

  def accept
    authorize_job_owner!
    @job_application.accept!
    UserMailer.application_accepted(@job_application).deliver_later
    redirect_to @job, notice: "Application accepted."
  end

  def reject
    authorize_job_owner!
    @job_application.reject!
    UserMailer.application_rejected(@job_application).deliver_later
    redirect_to @job, notice: "Application rejected."
  end

  def destroy
    if @job_application.user == current_user
      @job_application.withdraw!
      redirect_to @job, notice: "Application withdrawn."
    else
      redirect_to @job, alert: "Not authorized."
    end
  end

  private

  def set_job
    @job = Job.find(params[:job_id])
  end

  def set_job_application
    @job_application = @job.job_applications.find(params[:id])
  end

  def authorize_job_owner!
    redirect_to @job, alert: "Not authorized." unless @job.user == current_user
  end

  def job_application_params
    params.expect(job_application: [ :message ])
  end
end
