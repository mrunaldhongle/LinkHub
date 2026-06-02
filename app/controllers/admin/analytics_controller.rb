module Admin
  class AnalyticsController < ApplicationController
    before_action :authenticate_user!
    before_action :require_admin!

    def index
      @total_clicks   = LinkClick.count
      @clicks_today   = LinkClick.today.count
      @clicks_week    = LinkClick.this_week.count
      @clicks_month   = LinkClick.this_month.count
      @top_links      = Link.order(click_count: :desc).includes(:user).limit(10)
      @top_users      = User.joins(:link_clicks).group("users.id").order("COUNT(link_clicks.id) DESC").limit(10)
      @clicks_by_day  = LinkClick.where(clicked_at: 30.days.ago..Time.current).group_by_day(:clicked_at).count
      @users_by_day   = User.where(created_at: 30.days.ago..Time.current).group_by_day(:created_at).count
    end
  end
end
