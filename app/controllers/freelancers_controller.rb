class FreelancersController < ApplicationController
  allow_unauthenticated_access
  before_action :resume_session

  def index
    @freelancers = User.freelancers.order(:first_name).includes({ profile_image_attachment: :blob }, :received_reviews)

    if params[:query].present?
      q = "%#{ActiveRecord::Base.sanitize_sql_like(params[:query])}%"
      @freelancers = @freelancers.where("first_name LIKE ? OR last_name LIKE ? OR bio LIKE ?", q, q, q)
    end

    if params[:location].present?
      loc = params[:location].strip
      @freelancers = @freelancers.where(
        "city LIKE ? OR state LIKE ?",
        "%#{ActiveRecord::Base.sanitize_sql_like(loc)}%",
        "%#{ActiveRecord::Base.sanitize_sql_like(loc)}%"
      )
    end
  end
end
