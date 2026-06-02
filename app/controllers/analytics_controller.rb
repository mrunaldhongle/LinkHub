class AnalyticsController < ApplicationController
  before_action :authenticate_user!

  def index
    @links = current_user.links.order(click_count: :desc)
    @total_clicks  = current_user.total_clicks
    @clicks_today  = current_user.link_clicks.today.count
    @clicks_week   = current_user.link_clicks.this_week.count
    @clicks_month  = current_user.link_clicks.this_month.count
    @top_link      = @links.first
    @pagy, @links  = pagy(@links, limit: 10)

    # Chart data – clicks per day for last 30 days
    @clicks_by_day = current_user.link_clicks
      .where(clicked_at: 30.days.ago..Time.current)
      .group_by_day(:clicked_at)
      .count

    # Per-link breakdown
    @link_clicks_chart = current_user.links
      .pluck(:title, :click_count)
      .to_h
  end
end
