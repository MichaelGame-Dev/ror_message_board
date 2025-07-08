class ApplicationController < ActionController::Base
  include Authentication
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
    helper_method :current_user
    # before_action :set_current_session
  allow_browser versions: :modern
   private

  # def current_user
  #   @current_user ||= User.first User.find_by(id: session[:user_id]) if session[:user_id]
  # end
  def set_current_session
    # Assuming you have a way to get the current user's session object
    # This might be a custom session object or simply the current_user object itself
    Current.user # Or just Current.user = current_user if you don't have a session object
  end
  def require_user_logged_in!
    unless current_user
      flash[:alert] = "You must be logged in to do that."
      redirect_to login_path # Or wherever your login page is
    end
  end
end
