require "test_helper"

class EmailVerificationsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:alice)
    @user.update!(email_verified_at: nil)
  end

  test "should verify email with valid token" do
    token = @user.generate_token_for(:email_verification)

    get email_verification_url(token)

    assert_redirected_to new_session_url
    assert @user.reload.email_verified?
  end

  test "should reject invalid token" do
    get email_verification_url("bogus-token")

    assert_redirected_to new_session_url
    assert_not @user.reload.email_verified?
  end

  test "should resend verification email" do
    post email_verifications_url, params: { email_address: @user.email_address }

    assert_redirected_to new_session_url
    assert_enqueued_emails 1
  end

  test "should not resend to already verified user" do
    @user.verify_email!

    post email_verifications_url, params: { email_address: @user.email_address }

    assert_redirected_to new_session_url
    assert_enqueued_emails 0
  end

  test "should not reveal whether email exists" do
    post email_verifications_url, params: { email_address: "nobody@example.com" }

    assert_redirected_to new_session_url
  end
end
