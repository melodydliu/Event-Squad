class Job < ApplicationRecord
  belongs_to :user
  has_many :job_applications, dependent: :destroy
  has_many :applicants, through: :job_applications, source: :user
  has_many :bookmarks, dependent: :destroy
  has_many :reviews, dependent: :destroy

  validates :title, presence: true
  validates :description, presence: true, length: { minimum: 20 }
  validates :job_types, presence: true
  validate :job_types_are_valid
  validates :location, presence: true
  validates :city, presence: true
  validates :state, presence: true
  validates :event_date, presence: true
  validates :pay_rate, numericality: { greater_than: 0 }, allow_nil: true
  validates :pay_type, inclusion: { in: %w[hourly flat_rate] }, allow_nil: true
  validates :workers_needed, presence: true, numericality: { greater_than: 0, only_integer: true }
  validates :status, presence: true, inclusion: { in: %w[draft open filled in_progress completed cancelled] }

  scope :open_jobs, -> { where(status: "open") }
  scope :drafts, -> { where(status: "draft") }
  scope :published, -> { where.not(status: "draft") }
  scope :upcoming, -> { where("event_date >= ?", Date.current).order(event_date: :asc) }
  scope :recent, -> { order(created_at: :desc) }

  JOB_TYPES = {
    "catering_food_service" => "Catering & Food Service",
    "bar_beverage" => "Bar & Beverage",
    "floral_decor" => "Floral & Décor",
    "setup_breakdown" => "Setup & Breakdown",
    "event_coordination" => "Event Coordination",
    "photography_videography" => "Photography & Videography",
    "entertainment" => "Entertainment",
    "production_technical" => "Production & Technical",
    "hospitality_staffing" => "Hospitality & Staffing",
    "other" => "Other"
  }.freeze

  PAY_TYPES = {
    "hourly" => "Per Hour",
    "flat_rate" => "Flat Rate"
  }.freeze

  EXPERIENCE_LEVELS = {
    "none" => "No Experience Required",
    "beginner" => "Beginner (< 1 year)",
    "intermediate" => "Intermediate (1–3 years)",
    "experienced" => "Experienced (3+ years)"
  }.freeze

  def draft?
    status == "draft"
  end

  def open?
    status == "open"
  end

  def filled?
    status == "filled"
  end

  def completed?
    status == "completed"
  end

  def mark_filled!
    update!(status: "filled", filled_at: Time.current)
  end

  def mark_completed!
    update!(status: "completed")
  end

  def mark_cancelled!
    update!(status: "cancelled", cancelled_at: Time.current)
  end

  def paid?
    paid_at.present?
  end

  def publish!
    update!(status: "open", published_at: Time.current)
  end

  def mark_paid!(stripe_session_id: nil)
    update!(paid_at: Time.current, stripe_checkout_session_id: stripe_session_id)
    publish! if draft?
  end

  def accepted_applications
    job_applications.where(status: "accepted")
  end

  def pending_applications
    job_applications.where(status: "pending")
  end

  def job_type_labels
    Array(job_types).map { |t| JOB_TYPES[t] || t.titleize }
  end

  def pay_display
    return "Pay negotiable" unless pay_rate.present?
    "$#{format('%.0f', pay_rate)}#{pay_type == 'hourly' ? '/hr' : ' flat'}"
  end

  def pay_type_label
    PAY_TYPES[pay_type] || pay_type&.titleize
  end

  def experience_level_label
    EXPERIENCE_LEVELS[experience_level_required] || experience_level_required&.titleize
  end

  private

  def job_types_are_valid
    return unless job_types.is_a?(Array)
    invalid = job_types.reject { |t| JOB_TYPES.key?(t) }
    errors.add(:job_types, "contains invalid values: #{invalid.join(', ')}") if invalid.any?
  end
end
