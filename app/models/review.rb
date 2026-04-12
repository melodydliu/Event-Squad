class Review < ApplicationRecord
  belongs_to :reviewer, class_name: "User"
  belongs_to :reviewee, class_name: "User"
  belongs_to :job

  validates :rating, presence: true, inclusion: { in: 1..5 }
  validates :reviewer_id, uniqueness: { scope: [ :job_id, :reviewee_id ] }
  validate :reviewer_must_be_job_owner
  validate :reviewee_must_be_accepted_applicant

  private

  def reviewer_must_be_job_owner
    return unless reviewer && job
    errors.add(:base, "Only the job owner can leave a review") unless job.user == reviewer
  end

  def reviewee_must_be_accepted_applicant
    return unless reviewee && job
    unless job.accepted_applications.exists?(user: reviewee)
      errors.add(:base, "You can only review workers who were accepted for this job")
    end
  end
end
