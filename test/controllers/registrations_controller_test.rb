require "test_helper"

class RegistrationsControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get new_registration_url
    assert_response :success
  end

  test "should create user and send verification email" do
    assert_difference("User.count") do
      post registration_url, params: { user: {
        email_address: "newuser@example.com",
        password: "password",
        password_confirmation: "password",
        first_name: "New",
        last_name: "User",
        role: "freelancer"
      } }
    end
    assert_redirected_to new_session_url
    assert_enqueued_emails 1
    assert_nil User.last.email_verified_at
  end

  test "should not create user with invalid params" do
    assert_no_difference("User.count") do
      post registration_url, params: { user: {
        email_address: "",
        password: "password",
        password_confirmation: "password",
        first_name: "",
        last_name: "",
        role: "freelancer"
      } }
    end
    assert_response :unprocessable_entity
  end

  test "should not create user with mismatched passwords" do
    assert_no_difference("User.count") do
      post registration_url, params: { user: {
        email_address: "another@example.com",
        password: "password",
        password_confirmation: "different",
        first_name: "Test",
        last_name: "User",
        role: "freelancer"
      } }
    end
    assert_response :unprocessable_entity
  end
end
