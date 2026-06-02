class ProfilesController < ApplicationController
  def show
    @user = User.find_by!(username: params[:username])
    @links = @user.active_links
  end

  def qr
    @user = User.find_by!(username: params[:username])
    @profile_url = request.base_url + "/#{@user.username}"
    qr = RQRCode::QRCode.new(@profile_url)
    @svg = qr.as_svg(
      color:            "000",
      shape_rendering:  "crispEdges",
      module_size:      6,
      standalone:       true,
      use_path:         true
    )
    render layout: false, content_type: "image/svg+xml"
  end
end
