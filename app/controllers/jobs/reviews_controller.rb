class Jobs::ReviewsController < ApplicationController
  before_action :set_job
  before_action :authorize_job_owner!

  def new
    @reviewee = User.find(params[:reviewee_id])
    @review = Review.new
  end

  def create
    @review = Review.new(review_params)
    @review.reviewer = current_user
    @review.job = @job

    if @review.save
      redirect_to @job, notice: "Review submitted. Thank you!"
    else
      @reviewee = User.find(@review.reviewee_id)
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_job
    @job = Job.find(params[:job_id])
  end

  def authorize_job_owner!
    redirect_to @job, alert: "Not authorized." unless @job.user == current_user
  end

  def review_params
    params.expect(review: [ :reviewee_id, :rating, :body ])
  end
end
