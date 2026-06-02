# 🔗 LinkHub — Linktree Clone

A full-stack **link-in-bio** application built with **Ruby on Rails 8**, **PostgreSQL**, **Tailwind CSS**, **Devise**, and **Hotwire/Turbo**.

---

## ✨ Features

| Feature | Description |
|---|---|
| 🔐 Authentication | Devise — register, login, forgot password, profile management |
| 🔗 Link Management | Create, edit, delete, reorder (drag & drop), toggle visibility |
| 👤 Public Profile | Beautiful Linktree-style page at `/:username` |
| 📊 Analytics | Click tracking, daily stats, Chartkick charts |
| 🎨 Theme System | Dark / Light mode, saved per-user in the database |
| 🖼️ Media Uploads | Avatar + banner via Active Storage |
| 🌐 Social Icons | Twitter/X, Instagram, GitHub, LinkedIn, YouTube, TikTok |
| 📱 Mobile-First | Responsive sidebar, touch-friendly UI |
| 🔳 QR Codes | SVG QR code for every profile |
| 🛡️ Admin Panel | User management, platform analytics |
| 📦 Production Ready | Docker, docker-compose, PostgreSQL, env vars |

---

## 🚀 Quick Start

### Prerequisites
- Ruby 3.4+
- PostgreSQL 14+
- Node.js (for Tailwind build)

### 1. Clone & install
```bash
git clone <repo-url>
cd myapp
bundle install
```

### 2. Configure environment
```bash
cp .env.example .env
# Edit .env with your PostgreSQL credentials
```

### 3. Setup database
```bash
rails db:create db:migrate db:seed
```

### 4. Run the app
```bash
bin/dev
```

Visit **http://localhost:3000**

**Demo credentials:**
- Admin: `admin@linkhub.app` / `password123`
- Demo: `john@example.com` / `password123`

---

## 🐳 Docker Setup

```bash
# Copy env file
cp .env.example .env

# Start everything
docker-compose up --build

# running command
Start the Rails Server (Terminal 1)
In this first terminal, run the command to start the Ruby web server:
ruby bin/rails server
 Start the Tailwind CSS Compiler (Terminal 2)
run:ruby bin/rails tailwindcss:watch
# Visit http://localhost:3000
```

---

## 🗄️ Database Schema

```
users
  id, email, encrypted_password, username, display_name, bio
  theme, banner_color, admin
  twitter_url, instagram_url, github_url, linkedin_url, youtube_url, tiktok_url
  created_at, updated_at

links
  id, user_id, title, url, position, active, click_count
  icon, bg_color, text_color
  created_at, updated_at

link_clicks
  id, link_id, ip_address, user_agent, referrer, clicked_at
  created_at, updated_at
```

---

## 🛣️ Key Routes

| Method | Path | Description |
|---|---|---|
| GET | `/` | Landing page |
| GET | `/:username` | Public profile |
| GET | `/dashboard` | User dashboard |
| GET | `/dashboard/analytics` | Analytics page |
| GET | `/settings` | Profile settings |
| POST | `/links` | Create link |
| PATCH | `/links/:id` | Update link |
| DELETE | `/links/:id` | Delete link |
| PATCH | `/links/:id/toggle` | Toggle visibility |
| PATCH | `/links/reorder` | Drag-drop reorder |
| GET | `/admin` | Admin dashboard |

---

## 🏗️ Tech Stack

- **Rails 8.1** — MVC framework
- **PostgreSQL** — Database
- **Tailwind CSS 3** — Styling
- **Devise 4.9** — Authentication
- **Hotwire Turbo** — SPA-like navigation
- **Stimulus** — JavaScript framework
- **Active Storage** — File uploads
- **Chartkick + Groupdate** — Analytics charts
- **Pagy** — Pagination
- **rqrcode** — QR code generation

---

## 📁 Project Structure

```
app/
├── controllers/
│   ├── admin/            # Admin dashboard, users, analytics
│   ├── users/            # Custom Devise controllers
│   ├── application_controller.rb
│   ├── dashboard_controller.rb
│   ├── links_controller.rb
│   ├── analytics_controller.rb
│   ├── profiles_controller.rb
│   └── profile_settings_controller.rb
├── models/
│   ├── user.rb           # Devise + associations + validations
│   ├── link.rb           # Position, toggle, click tracking
│   └── link_click.rb     # Analytics recording
├── views/
│   ├── layouts/          # Application + profile + partials
│   ├── dashboard/        # Main dashboard
│   ├── links/            # CRUD + Turbo Stream views
│   ├── profiles/         # Public profile page
│   ├── analytics/        # Charts & stats
│   ├── profile_settings/ # Settings form
│   ├── admin/            # Admin panel views
│   └── devise/           # Custom auth pages
└── javascript/
    └── controllers/      # Stimulus controllers
        ├── sortable_controller.js   # Drag-drop
        ├── theme_controller.js      # Dark/light mode
        ├── sidebar_controller.js    # Mobile nav
        ├── copy_url_controller.js   # Clipboard
        └── flash_controller.js      # Auto-dismiss
```
