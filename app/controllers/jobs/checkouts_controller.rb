class Jobs::CheckoutsController < ApplicationController
  before_action :set_job
  before_action :authorize_owner!
  before_action :ensure_draft!

  def new
  end

  def create
    # TODO: When Stripe keys are configured, replace with:
    # checkout_session = Stripe::Checkout::Session.create(
    #   mode: "payment",
    #   line_items: [{
    #     price_data: {
    #       currency: "usd",
    #       unit_amount: 500,
    #       product_data: { name: "Job Posting: #{@job.title}" }
    #     },
    #     quantity: 1
    #   }],
    #   metadata: { job_id: @job.id, user_id: current_user.id },
    #   success_url: success_job_checkout_url(@job, session_id: "{CHECKOUT_SESSION_ID}"),
    #   cancel_url: job_url(@job)
    # )
    # @job.update!(stripe_checkout_session_id: checkout_session.id)
    # redirect_to checkout_session.url, allow_other_host: true

    # PLACEHOLDER: Simulate successful payment
    @job.mark_paid!
    redirect_to @job, notice: "Job published successfully!"
  end

  def success
    # TODO: When Stripe keys are configured, verify:
    # session = Stripe::Checkout::Session.retrieve(params[:session_id])
    # @job.mark_paid!(stripe_session_id: session.id) if session.payment_status == "paid"

    @job.mark_paid! unless @job.paid?
    redirect_to @job, notice: "Payment confirmed. Your job is now live!"
  end

  private

  def set_job
    @job = Job.find(params[:job_id])
  end

  def authorize_owner!
    redirect_to @job, alert: "Not authorized." unless @job.user == current_user
  end

  def ensure_draft!
    redirect_to @job, notice: "This job is already published." unless @job.draft?
  end
end
