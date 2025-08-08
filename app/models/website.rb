class Website < ApplicationRecord
  belongs_to :user
  belongs_to :theme

  def formatted_updated_at
    return "Just now" if updated_at > 1.hour.ago

    time_diff = Time.current - updated_at

    if time_diff < 24.hours
      hours = (time_diff / 1.hour).floor
      hours == 1 ? "1 hour ago" : "#{hours} hours ago"
    elsif time_diff <= 7.days
      days = (time_diff / 1.day).floor
      days == 1 ? "1 day ago" : "#{days} days ago"
    else
      "7+ days ago"
    end
  end
end
