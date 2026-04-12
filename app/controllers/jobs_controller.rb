class JobsController < ApplicationController
  allow_unauthenticated_access only: [ :index, :show ]
  before_action :resume_session, only: [ :index, :show ]
  before_action :set_job, only: [ :show, :edit, :update, :destroy ]
  before_action :authorize_owner!, only: [ :edit, :update, :destroy ]

  def index
    @jobs = Job.open_jobs.upcoming.includes(user: { profile_image_attachment: :blob })

    if params[:job_types].present?
      selected = Array(params[:job_types]).reject(&:blank?)
      if selected.any?
        condition = selected.map { "EXISTS (SELECT 1 FROM json_each(job_types) WHERE value = ?)" }.join(" OR ")
        @jobs = @jobs.where(condition, *selected)
      end
    end

    if params[:date_from].present?
      @jobs = @jobs.where("event_date >= ?", params[:date_from])
    end

    if params[:date_to].present?
      @jobs = @jobs.where("event_date <= ?", params[:date_to])
    end

    if params[:location].present?
      loc = params[:location].strip
      if loc.match?(/\A\d{5}\z/)
        @jobs = @jobs.where(zip_code: loc)
      else
        @jobs = @jobs.where(
          "city LIKE ? OR state LIKE ?",
          "%#{Job.sanitize_sql_like(loc)}%",
          "%#{Job.sanitize_sql_like(loc)}%"
        )
      end
    end

    @bookmarked_job_ids = authenticated? ? current_user.bookmarks.pluck(:job_id) : []
  end

  def show
    if @job.draft? && (!authenticated? || @job.user != current_user)
      redirect_to jobs_path, alert: "That job is not available." and return
    end
    @job_applications = @job.job_applications.includes(user: { profile_image_attachment: :blob }).order(created_at: :desc)
    @existing_application = @job_applications.find { |a| a.user_id == current_user.id } if authenticated?
    @job_application = JobApplication.new
    @is_bookmarked = authenticated? ? current_user.bookmarks.exists?(job: @job) : false
    @existing_reviews = @job.reviews.includes(:reviewer, :reviewee)
    @reviewed_user_ids = authenticated? ? @job.reviews.where(reviewer: current_user).pluck(:reviewee_id) : []
  end

  def new
    @job = current_user.posted_jobs.build
  end

  def create
    @job = current_user.posted_jobs.build(job_params)

    if @job.save
      redirect_to @job, notice: "Job saved as draft. Publish it when you're ready."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @job.update(job_params)
      redirect_to @job, notice: "Job updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @job.destroy
    redirect_to jobs_path, notice: "Job deleted.", status: :see_other
  end

  private

  def set_job
    @job = Job.find(params[:id])
  end

  def authorize_owner!
    redirect_to @job, alert: "Not authorized." unless @job.user == current_user
  end

  def job_params
    result = params.expect(job: [ :title, :description, { job_types: [] }, :location, :city, :state, :zip_code, :event_date, :start_time, :end_time, :pay_rate, :pay_type, :hours_estimate, :workers_needed, :experience_level_required, :tools_required, :dress_code, :parking_notes, :special_instructions ])
    result[:job_types] = Array(result[:job_types]).reject(&:blank?)
    result
  end
end
