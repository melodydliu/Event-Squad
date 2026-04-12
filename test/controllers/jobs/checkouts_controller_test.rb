require "test_helper"

class Jobs::CheckoutsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @draft_job = jobs(:draft_job)
    @published_job = jobs(:wedding_install)
  end

  test "should get new checkout page for draft job" do
    sign_in_as users(:alice)
    get new_job_checkout_url(@draft_job)
    assert_response :success
  end

  test "should redirect new if not owner" do
    sign_in_as users(:bob)
    get new_job_checkout_url(@draft_job)
    assert_redirected_to job_url(@draft_job)
  end

  test "should redirect new if job already published" do
    sign_in_as users(:alice)
    get new_job_checkout_url(@published_job)
    assert_redirected_to job_url(@published_job)
  end

  test "should publish job on create" do
    sign_in_as users(:alice)
    post job_checkout_url(@draft_job)
    @draft_job.reload
    assert_equal "open", @draft_job.status
    assert_not_nil @draft_job.paid_at
    assert_redirected_to job_url(@draft_job)
  end

  test "should handle success callback" do
    sign_in_as users(:alice)
    get success_job_checkout_url(@draft_job)
    @draft_job.reload
    assert_equal "open", @draft_job.status
    assert_not_nil @draft_job.paid_at
    assert_redirected_to job_url(@draft_job)
  end
end
