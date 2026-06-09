source "https://rubygems.org"

gem "rails", "~> 8.1.3"

# Asset pipeline
gem "propshaft"

# Database
gem "sqlite3", ">= 2.1", group: [:development, :test]
gem "pg", "~> 1.5", group: :production

# Web server
gem "puma", ">= 5.0"
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"
gem "jbuilder"

# Authentication
gem "devise", "~> 4.9"

# Tailwind CSS
gem "tailwindcss-rails", "~> 3.3"

# Image processing for Active Storage
gem "image_processing", "~> 1.2"

# Analytics charts
gem "chartkick"
gem "groupdate"

# QR Code generation
gem "rqrcode", "~> 2.2"

# Pagination
gem "pagy", "~> 43.5"

# Background jobs / caching
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

# Reduces boot times through caching
gem "bootsnap", require: false

# Windows timezone data
gem "tzinfo-data", platforms: %i[ windows jruby ]

# Deploy
gem "kamal", require: false
gem "thruster", require: false

group :development, :test do
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"
  gem "bundler-audit", require: false
  gem "brakeman", require: false
  gem "rubocop-rails-omakase", require: false
end

group :development do
  gem "web-console"
end

group :test do
  gem "capybara"
  gem "selenium-webdriver"
end
