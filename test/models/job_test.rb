require "test_helper"

class JobTest < ActiveSupport::TestCase
  test "valid job" do
    job = Job.new(
      title: "Test Job",
      description: "A test job description that is long enough",
      job_types: [ "setup_breakdown" ],
      location: "Test Venue",
      city: "Austin",
      state: "TX",
      event_date: 1.week.from_now,
      pay_rate: 25.00,
      workers_needed: 1,
      user: users(:alice)
    )
    assert job.valid?
  end

  test "requires title" do
    job = jobs(:wedding_install)
    job.title = ""
    assert_not job.valid?
  end

  test "requires description of at least 20 characters" do
    job = jobs(:wedding_install)
    job.description = "too short"
    assert_not job.valid?
  end

  test "requires at least one job type" do
    job = jobs(:wedding_install)
    job.job_types = []
    assert_not job.valid?
  end

  test "requires valid job types" do
    job = jobs(:wedding_install)
    job.job_types = [ "invalid_type" ]
    assert_not job.valid?
  end

  test "pay rate must be positive when provided" do
    job = jobs(:wedding_install)
    job.pay_rate = 0
    assert_not job.valid?
  end

  test "pay rate can be nil" do
    job = jobs(:wedding_install)
    job.pay_rate = nil
    job.pay_type = nil
    assert job.valid?
  end

  test "open_jobs scope returns only open jobs" do
    open_jobs = Job.open_jobs
    assert open_jobs.all? { |j| j.status == "open" }
  end

  test "requires valid pay_type when provided" do
    job = jobs(:wedding_install)
    job.pay_type = "invalid"
    assert_not job.valid?
  end

  test "defaults pay_type to hourly" do
    job = Job.new
    assert_equal "hourly", job.pay_type
  end

  test "mark_filled! changes status and sets filled_at" do
    job = jobs(:wedding_install)
    job.mark_filled!
    assert_equal "filled", job.status
    assert_not_nil job.filled_at
  end

  test "mark_cancelled! changes status and sets cancelled_at" do
    job = jobs(:wedding_install)
    job.mark_cancelled!
    assert_equal "cancelled", job.status
    assert_not_nil job.cancelled_at
  end

  test "mark_completed! changes status" do
    job = jobs(:wedding_install)
    job.mark_completed!
    assert_equal "completed", job.status
  end

  test "job_type_labels returns human readable labels" do
    job = jobs(:wedding_install)
    assert_equal [ "Setup & Breakdown", "Floral & Décor" ], job.job_type_labels
  end

  test "pay_type_label returns human readable label" do
    job = jobs(:wedding_install)
    assert_equal "Per Hour", job.pay_type_label
  end

  test "defaults status to draft" do
    job = Job.new
    assert_equal "draft", job.status
  end

  test "draft? returns true for draft jobs" do
    job = jobs(:draft_job)
    assert job.draft?
  end

  test "paid? returns true when paid_at is set" do
    job = jobs(:wedding_install)
    assert job.paid?
  end

  test "paid? returns false when paid_at is nil" do
    job = jobs(:draft_job)
    assert_not job.paid?
  end

  test "publish! changes status to open and sets published_at" do
    job = jobs(:draft_job)
    job.publish!
    assert_equal "open", job.status
    assert_not_nil job.published_at
  end

  test "mark_paid! sets paid_at and publishes draft" do
    job = jobs(:draft_job)
    job.mark_paid!
    assert_not_nil job.paid_at
    assert_equal "open", job.status
    assert_not_nil job.published_at
  end

  test "drafts scope returns only draft jobs" do
    drafts = Job.drafts
    assert drafts.all? { |j| j.status == "draft" }
    assert drafts.any?
  end

  test "published scope excludes drafts" do
    published = Job.published
    assert published.none? { |j| j.status == "draft" }
  end
end
