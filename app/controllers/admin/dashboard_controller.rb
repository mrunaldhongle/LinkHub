module Admin
  class DashboardController < ApplicationController
    before_action :authenticate_user!
    before_action :require_admin!

    def index
      @total_users  = User.count
      @total_links  = Link.count
      @total_clicks = LinkClick.count
      @new_users_today = User.where(created_at: Date.current.all_day).count
      @recent_users = User.recent.limit(10)
      @top_links    = Link.order(click_count: :desc).limit(5)
      @clicks_by_day = LinkClick
        .where(clicked_at: 30.days.ago..Time.current)
        .group_by_day(:clicked_at)
        .count
    end
  end
end
