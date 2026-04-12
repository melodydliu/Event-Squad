class EmailVerificationsController < ApplicationController
  allow_unauthenticated_access
  rate_limit to: 5, within: 3.minutes, only: :create, with: -> { redirect_to new_session_path, alert: "Try again later." }

  def show
    user = User.find_by_token_for(:email_verification, params[:token])

    if user
      user.verify_email!
      redirect_to new_session_path, notice: "Email verified! You can now sign in."
    else
      redirect_to new_session_path, alert: "Verification link is invalid or has expired."
    end
  end

  def create
    if user = User.find_by(email_address: params[:email_address])
      UserMailer.email_verification(user).deliver_later unless user.email_verified?
    end

    redirect_to new_session_path, notice: "If that email exists, we sent a new verification link."
  end
end
