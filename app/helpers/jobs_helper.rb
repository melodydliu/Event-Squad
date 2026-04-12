module JobsHelper
  def job_status_badge_class(status)
    case status
    when "draft"       then "bg-slate-100 text-slate-600"
    when "open"        then "bg-green-100 text-green-700"
    when "filled"      then "bg-blue-100 text-blue-700"
    when "in_progress" then "bg-amber-100 text-amber-700"
    when "completed"   then "bg-slate-100 text-slate-500"
    when "cancelled"   then "bg-red-100 text-red-600"
    else "bg-slate-100 text-slate-600"
    end
  end

  def application_status_badge_class(status)
    case status
    when "pending"   then "bg-amber-100 text-amber-700"
    when "accepted"  then "bg-green-100 text-green-700"
    when "rejected"  then "bg-red-100 text-red-600"
    when "withdrawn" then "bg-slate-100 text-slate-500"
    else "bg-slate-100 text-slate-600"
    end
  end

  def format_job_time(job)
    if job.start_time.present? && job.end_time.present?
      "#{job.start_time.strftime("%-l:%M %p")} &ndash; #{job.end_time.strftime("%-l:%M %p")}".html_safe
    elsif job.start_time.present?
      "Starts at #{job.start_time.strftime("%-l:%M %p")}"
    elsif job.end_time.present?
      "Ends at #{job.end_time.strftime("%-l:%M %p")}"
    end
  end

  def star_rating_html(rating, max: 5)
    return "" unless rating
    filled = rating.round
    stars = filled.times.map { %(<span class="text-amber-400">&#9733;</span>) } +
            (max - filled).times.map { %(<span class="text-slate-300">&#9733;</span>) }
    stars.join.html_safe
  end
end
