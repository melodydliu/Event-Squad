class UserMailer < ApplicationMailer
  def email_verification(user)
    @user = user
    mail to: @user.email_address, subject: "Verify your email address"
  end

  def application_submitted(job_application)
    @job_application = job_application
    @job = job_application.job
    @applicant = job_application.user
    @business = @job.user
    mail to: @business.email_address, subject: "New application for #{@job.title}"
  end

  def application_accepted(job_application)
    @job_application = job_application
    @job = job_application.job
    @applicant = job_application.user
    mail to: @applicant.email_address, subject: "You've been accepted for #{@job.title}"
  end

  def application_rejected(job_application)
    @job_application = job_application
    @job = job_application.job
    @applicant = job_application.user
    mail to: @applicant.email_address, subject: "Update on your application for #{@job.title}"
  end
end
