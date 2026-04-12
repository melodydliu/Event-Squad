require "test_helper"

class ProfilesControllerTest < ActionDispatch::IntegrationTest
  setup do
    sign_in_as users(:alice)
  end

  test "should get show" do
    get profile_url
    assert_response :success
    assert_select "h1", "Profile"
  end

  test "should get edit" do
    get edit_profile_url
    assert_response :success
  end

  test "should update profile" do
    patch profile_url, params: { user: { first_name: "Alicia", bio: "Updated bio" } }
    assert_redirected_to profile_url
    assert_equal "Alicia", users(:alice).reload.first_name
  end

  test "should not update with invalid params" do
    patch profile_url, params: { user: { first_name: "" } }
    assert_response :unprocessable_entity
  end

  test "should redirect when unauthenticated" do
    sign_out
    get profile_url
    assert_redirected_to new_session_url
  end
end
