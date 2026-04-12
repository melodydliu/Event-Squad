require "test_helper"

class AccountsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:alice)
    sign_in_as @user
  end

  test "should get account page" do
    get account_url
    assert_response :success
  end

  test "should redirect when unauthenticated" do
    sign_out
    get account_url
    assert_redirected_to new_session_url
  end

  test "should update email with correct password" do
    patch update_email_account_url, params: {
      email_address: "newalice@example.com",
      current_password: "password"
    }
    assert_redirected_to account_url
    assert_equal "newalice@example.com", @user.reload.email_address
    assert_nil @user.email_verified_at
  end

  test "should not update email with wrong password" do
    patch update_email_account_url, params: {
      email_address: "newalice@example.com",
      current_password: "wrong"
    }
    assert_redirected_to account_url
    assert_equal "alice@example.com", @user.reload.email_address
  end

  test "should update password with correct current password" do
    patch update_password_account_url, params: {
      current_password: "password",
      password: "newpassword123",
      password_confirmation: "newpassword123"
    }
    assert_redirected_to account_url
    assert @user.reload.authenticate("newpassword123")
  end

  test "should not update password with wrong current password" do
    patch update_password_account_url, params: {
      current_password: "wrong",
      password: "newpassword123",
      password_confirmation: "newpassword123"
    }
    assert_redirected_to account_url
    assert @user.reload.authenticate("password")
  end

  test "should not update password when confirmation does not match" do
    patch update_password_account_url, params: {
      current_password: "password",
      password: "newpassword123",
      password_confirmation: "different"
    }
    assert_redirected_to account_url
    assert @user.reload.authenticate("password")
  end
end
