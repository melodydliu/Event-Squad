require "test_helper"

class JobApplicationTest < ActiveSupport::TestCase
  test "valid application" do
    application = JobApplication.new(
      job: jobs(:delivery_run),
      user: users(:carol),
      message: "I'd love to help!"
    )
    assert application.valid?
  end

  test "cannot apply to own job" do
    application = JobApplication.new(
      job: jobs(:wedding_install),
      user: users(:alice),
      message: "This is my own job"
    )
    assert_not application.valid?
    assert_includes application.errors[:base], "You cannot apply to your own job"
  end

  test "cannot apply twice to same job" do
    application = JobApplication.new(
      job: jobs(:wedding_install),
      user: users(:bob)
    )
    assert_not application.valid?
  end

  test "accept! changes status and sets accepted_at" do
    application = job_applications(:bob_applies_wedding)
    application.accept!
    assert_equal "accepted", application.status
    assert_not_nil application.accepted_at
  end

  test "reject! changes status and sets rejected_at" do
    application = job_applications(:bob_applies_wedding)
    application.reject!
    assert_equal "rejected", application.status
    assert_not_nil application.rejected_at
  end

  test "withdraw! changes status and sets withdrawn_at" do
    application = job_applications(:bob_applies_wedding)
    application.withdraw!
    assert_equal "withdrawn", application.status
    assert_not_nil application.withdrawn_at
  end

  test "sets applied_at on create" do
    application = JobApplication.create!(
      job: jobs(:delivery_run),
      user: users(:carol),
      message: "I'd love to help!"
    )
    assert_not_nil application.applied_at
  end

  test "cannot apply to draft job" do
    application = JobApplication.new(
      job: jobs(:draft_job),
      user: users(:bob),
      message: "I want to help!"
    )
    assert_not application.valid?
    assert_includes application.errors[:job], "is not accepting applications"
  end
end
