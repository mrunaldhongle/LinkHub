class User < ApplicationRecord
  # Devise modules
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable, :trackable

  # Active Storage
  has_one_attached :avatar
  has_one_attached :banner

  # Associations
  has_many :links, -> { order(position: :asc) }, dependent: :destroy
  has_many :link_clicks, through: :links

  # Validations
  validates :username,
            presence: true,
            uniqueness: { case_sensitive: false },
            format: { with: /\A[a-zA-Z0-9_]{3,30}\z/, message: "can only contain letters, numbers, and underscores (3–30 chars)" },
            exclusion: { in: %w[admin dashboard settings analytics links home profiles], message: "is reserved" }
  validates :display_name, length: { maximum: 60 }
  validates :bio,          length: { maximum: 300 }
  validates :theme, inclusion: { in: %w[light dark] }

  # Normalise username to lowercase
  before_save :downcase_username

  # Scopes
  scope :admins, -> { where(admin: true) }
  scope :recent, -> { order(created_at: :desc) }

  # Public helpers
  def to_param
    username
  end

  def active_links
    links.where(active: true)
  end

  def total_clicks
    link_clicks.count
  end

  def avatar_url
    avatar.attached? ? avatar : nil
  end

  def banner_url
    banner.attached? ? banner : nil
  end

  def profile_url(host)
    "#{host}/#{username}"
  end

  def social_links
    {
      twitter:   twitter_url,
      instagram: instagram_url,
      github:    github_url,
      linkedin:  linkedin_url,
      youtube:   youtube_url,
      tiktok:    tiktok_url
    }.reject { |_, v| v.blank? }
  end

  private

  def downcase_username
    self.username = username.downcase if username.present?
  end
end
