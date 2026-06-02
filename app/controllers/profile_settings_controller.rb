class ProfileSettingsController < ApplicationController
  before_action :authenticate_user!

  def edit
    @user = current_user
  end

  def update
    @user = current_user
    if @user.update(profile_params)
      # Save theme to cookie as well for guest pages
      cookies[:theme] = @user.theme
      respond_to do |format|
        format.html { redirect_to edit_profile_settings_path, notice: "Profile updated!" }
        format.turbo_stream
      end
    else
      respond_to do |format|
        format.html { render :edit, status: :unprocessable_entity }
        format.turbo_stream { render :update_error, status: :unprocessable_entity }
      end
    end
  end

  def qr_code
    @profile_url = request.base_url + "/#{current_user.username}"
    qr = RQRCode::QRCode.new(@profile_url)
    @svg = qr.as_svg(
      color:           "000",
      shape_rendering: "crispEdges",
      module_size:     5,
      standalone:      true,
      use_path:        true
    )
    render layout: false
  end

  private

  def profile_params
    params.require(:user).permit(
      :username, :display_name, :bio, :theme,
      :banner_color,
      :twitter_url, :instagram_url, :github_url,
      :linkedin_url, :youtube_url, :tiktok_url,
      :avatar, :banner
    )
  end
end
