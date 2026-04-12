class JobApplication < ApplicationRecord
  belongs_to :job
  belongs_to :user

  validates :status, presence: true, inclusion: { in: %w[pending accepted rejected withdrawn] }
  validates :user_id, uniqueness: { scope: :job_id, message: "has already applied to this job" }
  validate :cannot_apply_to_own_job
  validate :job_must_be_open, on: :create

  before_create :set_applied_at

  scope :pending, -> { where(status: "pending") }
  scope :accepted, -> { where(status: "accepted") }

  def accept!
    update!(status: "accepted", accepted_at: Time.current)
  end

  def reject!
    update!(status: "rejected", rejected_at: Time.current)
  end

  def withdraw!
    update!(status: "withdrawn", withdrawn_at: Time.current)
  end

  def pending?
    status == "pending"
  end

  def accepted?
    status == "accepted"
  end

  private

  def set_applied_at
    self.applied_at ||= Time.current
  end

  def cannot_apply_to_own_job
    if job && user == job.user
      errors.add(:base, "You cannot apply to your own job")
    end
  end

  def job_must_be_open
    errors.add(:job, "is not accepting applications") unless job&.open?
  end
end
