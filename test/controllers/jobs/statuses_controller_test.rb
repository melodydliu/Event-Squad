require "test_helper"

class Jobs::StatusesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @job = jobs(:wedding_install)
    sign_in_as users(:alice)
  end

  test "should mark job as filled" do
    patch job_status_url(@job), params: { status: "filled" }
    assert_redirected_to job_url(@job)
    assert_equal "filled", @job.reload.status
    assert_not_nil @job.filled_at
  end

  test "should mark filled job as completed" do
    @job.mark_filled!
    patch job_status_url(@job), params: { status: "completed" }
    assert_redirected_to job_url(@job)
    assert_equal "completed", @job.reload.status
  end

  test "should not allow non-owner to change status" do
    sign_in_as users(:bob)
    patch job_status_url(@job), params: { status: "filled" }
    assert_redirected_to job_url(@job)
    assert_equal "open", @job.reload.status
  end

  test "should reject invalid status" do
    patch job_status_url(@job), params: { status: "bogus" }
    assert_redirected_to job_url(@job)
    assert_equal "open", @job.reload.status
  end
end
