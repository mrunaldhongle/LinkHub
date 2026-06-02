class LinkClick < ApplicationRecord
  belongs_to :link

  validates :clicked_at, presence: true

  before_validation :set_clicked_at

  scope :today,       -> { where(clicked_at: Date.current.all_day) }
  scope :this_week,   -> { where(clicked_at: 1.week.ago..Time.current) }
  scope :this_month,  -> { where(clicked_at: 1.month.ago..Time.current) }
  scope :recent,      -> { order(clicked_at: :desc) }

  def self.record!(link, request)
    create!(
      link:       link,
      ip_address: request.remote_ip,
      user_agent: request.user_agent,
      referrer:   request.referer,
      clicked_at: Time.current
    )
  end

  private

  def set_clicked_at
    self.clicked_at ||= Time.current
  end
end
