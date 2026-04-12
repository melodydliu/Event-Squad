require "application_system_test_case"

class JobFlowsTest < ApplicationSystemTestCase
  test "browsing jobs without signing in" do
    visit jobs_url
    assert_text "Browse Jobs"
    assert_text jobs(:wedding_install).title
  end

  test "creating a job" do
    sign_in users(:alice)

    visit new_job_url
    fill_in "Job Title", with: "Garden Party Setup"
    fill_in "Description", with: "Need help setting up floral arrangements for an outdoor garden party event."
    select "Event Setup", from: "Type of Work"
    fill_in "Venue / Address", with: "Rose Garden, 100 Park Ave"
    fill_in "job[city]", with: "Austin"
    fill_in "job[state]", with: "TX"
    event_date = 2.weeks.from_now.strftime("%Y-%m-%dT%H:%M")
    execute_script("document.querySelector('input[type=\"datetime-local\"]').value = arguments[0]", event_date)
    fill_in "Pay Rate", with: "25"
    fill_in "Workers Needed", with: "3"
    click_button "Create Job"

    assert_text "Job posted successfully"
    assert_text "Garden Party Setup"
  end

  test "applying to a job" do
    sign_in users(:carol)

    visit job_url(jobs(:delivery_run))
    fill_in "job_application[message]", with: "I have a van and know the area well!"
    click_button "Apply Now"

    assert_text "Application submitted"
  end

  test "viewing dashboard" do
    sign_in users(:alice)

    visit dashboard_url
    assert_text "Dashboard"
    assert_text "My Posted Jobs"
    assert_text jobs(:wedding_install).title
  end
end
