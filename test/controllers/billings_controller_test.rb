require "test_helper"

class BillingsControllerTest < ActionDispatch::IntegrationTest
  test "should get billing page when authenticated" do
    sign_in_as users(:alice)
    get billing_url
    assert_response :success
  end

  test "should redirect when unauthenticated" do
    get billing_url
    assert_redirected_to new_session_url
  end
end
