require "test_helper"

class JobApplicationsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @job = jobs(:delivery_run)
  end

  test "should create application" do
    sign_in_as users(:carol)
    assert_difference("JobApplication.count") do
      post job_job_applications_url(@job), params: { job_application: { message: "I can help!" } }
    end
    assert_redirected_to job_url(@job)
  end

  test "should not create application when unauthenticated" do
    post job_job_applications_url(@job), params: { job_application: { message: "I can help!" } }
    assert_redirected_to new_session_url
  end

  test "owner can accept application" do
    sign_in_as users(:alice)
    application = job_applications(:bob_applies_delivery)
    patch accept_job_job_application_url(@job, application)
    assert_redirected_to job_url(@job)
    assert_equal "accepted", application.reload.status
  end

  test "owner can reject application" do
    sign_in_as users(:alice)
    application = job_applications(:bob_applies_delivery)
    patch reject_job_job_application_url(@job, application)
    assert_redirected_to job_url(@job)
    assert_equal "rejected", application.reload.status
  end

  test "applicant can withdraw" do
    sign_in_as users(:bob)
    application = job_applications(:bob_applies_delivery)
    delete job_job_application_url(@job, application)
    assert_redirected_to job_url(@job)
    assert_equal "withdrawn", application.reload.status
  end
end
