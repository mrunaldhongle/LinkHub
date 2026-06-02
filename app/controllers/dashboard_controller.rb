class DashboardController < ApplicationController
  before_action :authenticate_user!

  def index
    @links = current_user.links.ordered
    @total_clicks = current_user.total_clicks
    @total_links  = @links.count
    @active_links = @links.count(&:active?)
    @top_link     = current_user.links.order(click_count: :desc).first
    @recent_clicks = current_user.link_clicks.recent.limit(5)
    @clicks_today  = current_user.link_clicks.today.count
    @query = params[:q]
    @links = @links.where("title ILIKE ?", "%#{@query}%") if @query.present?
  end

  def preview
    @user = current_user
    @links = @user.active_links
    render "profiles/show", layout: "profile"
  end
end
