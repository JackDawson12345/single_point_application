class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  def admin?
    unless current_user.role == 0
      if current_user.role == 1
        redirect_to manage_dashboard_path, error: "Unauthorized access"
      else
        redirect_to root_path, error: "Unauthorized access"
      end
    end
  end

  def manage?
    unless current_user.role == 1
      if current_user.role == 0
        redirect_to admin_dashboard_path, error: "Unauthorized access"
      else
        redirect_to root_path, error: "Unauthorized access"
      end
    end
  end
end
