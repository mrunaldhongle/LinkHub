class ApplicationController < ActionController::Base
  include Pagy::Backend

  before_action :configure_permitted_parameters, if: :devise_controller?
  before_action :set_theme

  # Allow Turbo stream responses for Devise
  before_action :set_turbo_frame_format

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:username, :display_name])
    devise_parameter_sanitizer.permit(:account_update, keys: [
      :username, :display_name, :bio, :theme,
      :banner_color, :twitter_url, :instagram_url,
      :github_url, :linkedin_url, :youtube_url, :tiktok_url,
      :avatar, :banner
    ])
  end

  def set_theme
    if current_user
      @theme = current_user.theme || "light"
    else
      @theme = cookies[:theme] || "light"
    end
  end

  def set_turbo_frame_format
    # Nothing needed — Turbo handles this automatically
  end

  def require_admin!
    redirect_to root_path, alert: "Not authorized." unless current_user&.admin?
  end

  def after_sign_in_path_for(resource)
    dashboard_path
  end

  def after_sign_out_path_for(resource_or_scope)
    root_path
  end
end
