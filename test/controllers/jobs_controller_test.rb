require "test_helper"

class JobsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @job = jobs(:wedding_install)
  end

  test "should get index" do
    get jobs_url
    assert_response :success
  end

  test "should show job" do
    get job_url(@job)
    assert_response :success
  end

  test "should get new when authenticated" do
    sign_in_as users(:alice)
    get new_job_url
    assert_response :success
  end

  test "should redirect new when unauthenticated" do
    get new_job_url
    assert_redirected_to new_session_url
  end

  test "should create job as draft" do
    sign_in_as users(:alice)
    assert_difference("Job.count") do
      post jobs_url, params: { job: {
        title: "New Job",
        description: "A description that is at least twenty characters long",
        job_types: [ "setup_breakdown" ],
        location: "Test Venue",
        city: "Austin",
        state: "TX",
        event_date: 1.week.from_now,
        pay_rate: 30.00,
        workers_needed: 2
      } }
    end
    assert_equal "draft", Job.last.status
    assert_redirected_to job_url(Job.last)
  end

  test "should update own job" do
    sign_in_as users(:alice)
    patch job_url(@job), params: { job: { title: "Updated Title", job_types: [ "setup_breakdown" ] } }
    assert_redirected_to job_url(@job)
    assert_equal "Updated Title", @job.reload.title
  end

  test "should not update others job" do
    sign_in_as users(:bob)
    patch job_url(@job), params: { job: { title: "Hacked" } }
    assert_redirected_to job_url(@job)
    assert_not_equal "Hacked", @job.reload.title
  end

  test "should destroy own job" do
    sign_in_as users(:alice)
    assert_difference("Job.count", -1) do
      delete job_url(@job)
    end
    assert_redirected_to jobs_url
  end

  test "should not show draft job to non-owner" do
    sign_in_as users(:bob)
    get job_url(jobs(:draft_job))
    assert_redirected_to jobs_url
  end

  test "should not show draft job to unauthenticated user" do
    get job_url(jobs(:draft_job))
    assert_redirected_to jobs_url
  end

  test "should show draft job to owner" do
    sign_in_as users(:alice)
    get job_url(jobs(:draft_job))
    assert_response :success
  end

  test "draft jobs should not appear in index" do
    get jobs_url
    assert_response :success
    assert_no_match jobs(:draft_job).title, response.body
  end
end
