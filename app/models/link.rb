class Link < ApplicationRecord
  belongs_to :user
  has_many :link_clicks, dependent: :destroy

  # Validations
  validates :title, presence: true, length: { maximum: 100 }
  validates :url,   presence: true, format: { with: URI::DEFAULT_PARSER.make_regexp(%w[http https]), message: "must be a valid URL (http/https)" }
  validates :position, numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  # Callbacks
  before_create :set_position

  # Scopes
  scope :active,   -> { where(active: true) }
  scope :inactive, -> { where(active: false) }
  scope :ordered,  -> { order(position: :asc) }

  # Reorder all links for a user
  def self.reorder_for_user!(user, ordered_ids)
    transaction do
      ordered_ids.each_with_index do |id, index|
        user.links.where(id: id).update_all(position: index)
      end
    end
  end

  def increment_click!
    increment!(:click_count)
  end

  def toggle_active!
    update!(active: !active)
  end

  def clicks_by_day(days = 30)
    link_clicks
      .where(clicked_at: days.days.ago..Time.current)
      .group_by_day(:clicked_at, range: days.days.ago..Time.current)
      .count
  end

  private

  def set_position
    max = user.links.maximum(:position) || -1
    self.position = max + 1
  end
end
