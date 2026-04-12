class ProfilesController < ApplicationController
  def show
  end

  def edit
  end

  def update
    if current_user.update(profile_params)
      redirect_to profile_path, notice: "Profile updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def profile_params
    params.expect(user: [ :first_name, :last_name, :role, :bio, :city, :state, :phone, :years_experience, :instagram_handle, :website_url, :profile_image, accepted_payments: [] ])
  end
end
