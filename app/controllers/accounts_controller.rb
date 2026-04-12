class AccountsController < ApplicationController
  def show
  end

  def update_email
    if current_user.authenticate(params[:current_password])
      old_email = current_user.email_address

      if current_user.update(email_params)
        if current_user.email_address != old_email
          current_user.update!(email_verified_at: nil)
          UserMailer.email_verification(current_user).deliver_later
          redirect_to account_path, notice: "Email updated. Check your inbox to verify your new address."
        else
          redirect_to account_path, notice: "No changes made."
        end
      else
        redirect_to account_path, alert: current_user.errors.full_messages.to_sentence
      end
    else
      redirect_to account_path, alert: "Current password is incorrect."
    end
  end

  def update_password
    if current_user.authenticate(params[:current_password])
      if params[:password].blank?
        redirect_to account_path, alert: "New password can't be blank." and return
      end

      if params[:password] != params[:password_confirmation]
        redirect_to account_path, alert: "New password and confirmation don't match." and return
      end

      if current_user.update(password_params)
        redirect_to account_path, notice: "Password updated."
      else
        redirect_to account_path, alert: current_user.errors.full_messages.to_sentence
      end
    else
      redirect_to account_path, alert: "Current password is incorrect."
    end
  end

  private

  def email_params
    params.permit(:email_address)
  end

  def password_params
    params.permit(:password, :password_confirmation)
  end
end
