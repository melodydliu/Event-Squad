class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy

  has_many :posted_jobs, class_name: "Job", dependent: :destroy
  has_many :job_applications, dependent: :destroy
  has_many :applied_jobs, through: :job_applications, source: :job
  has_many :bookmarks, dependent: :destroy
  has_many :saved_jobs, through: :bookmarks, source: :job
  has_many :given_reviews, class_name: "Review", foreign_key: :reviewer_id, dependent: :destroy
  has_many :received_reviews, class_name: "Review", foreign_key: :reviewee_id, dependent: :destroy
  has_one_attached :profile_image

  pay_customer

  generates_token_for :email_verification, expires_in: 24.hours do
    email_address
  end

  normalizes :email_address, with: ->(e) { e.strip.downcase }
  normalizes :instagram_handle, with: ->(h) { h&.strip&.delete_prefix("@") }

  validates :first_name, presence: true
  validates :last_name, presence: true
  validates :role, presence: true, inclusion: { in: %w[business freelancer both] }
  validates :years_experience, numericality: { greater_than_or_equal_to: 0, only_integer: true }, allow_nil: true

  PAYMENT_METHODS = %w[venmo zelle cashapp paypal bank_transfer].freeze

  PAYMENT_METHOD_LABELS = {
    "venmo" => "Venmo",
    "zelle" => "Zelle",
    "cashapp" => "CashApp",
    "paypal" => "PayPal",
    "bank_transfer" => "Bank Transfer"
  }.freeze

  scope :businesses, -> { where(role: %w[business both]) }
  scope :freelancers, -> { where(role: %w[freelancer both]) }

  def full_name
    "#{first_name} #{last_name}"
  end

  def business?
    role.in?(%w[business both])
  end

  def freelancer?
    role.in?(%w[freelancer both])
  end

  def average_rating
    received_reviews.average(:rating)&.round(1)
  end

  def email_verified?
    email_verified_at.present?
  end

  def verify_email!
    update!(email_verified_at: Time.current)
  end
end
