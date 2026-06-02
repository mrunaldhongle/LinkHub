# db/seeds.rb — Sample data for development

puts "🌱 Seeding database..."

# Admin user
admin = User.find_or_create_by!(email: "admin@linkhub.app") do |u|
  u.username     = "superuser"
  u.display_name = "LinkHub Admin"
  u.password     = "password123"
  u.bio          = "The admin of LinkHub. 🔗"
  u.theme        = "dark"
  u.admin        = true
  u.banner_color = "#6366f1"
  u.github_url   = "https://github.com"
  u.twitter_url  = "https://twitter.com"
end
puts "  ✅ Admin: admin@linkhub.app / password123"

# Demo users
[
  { username: "johndoe",   display_name: "John Doe",   email: "john@example.com",  bio: "Developer & creator 🚀", banner_color: "#10b981", theme: "light" },
  { username: "janedoe",   display_name: "Jane Doe",   email: "jane@example.com",  bio: "Designer & artist 🎨",  banner_color: "#f59e0b", theme: "dark"  },
  { username: "devuser",   display_name: "Dev User",   email: "dev@example.com",   bio: "Building cool things ⚡", banner_color: "#8b5cf6", theme: "light" },
].each do |attrs|
  user = User.find_or_create_by!(email: attrs[:email]) do |u|
    u.username     = attrs[:username]
    u.display_name = attrs[:display_name]
    u.password     = "password123"
    u.bio          = attrs[:bio]
    u.banner_color = attrs[:banner_color]
    u.theme        = attrs[:theme]
    u.twitter_url  = "https://twitter.com/#{attrs[:username]}"
    u.github_url   = "https://github.com/#{attrs[:username]}"
  end

  # Add sample links
  sample_links = [
    { title: "My Portfolio",    url: "https://example.com",         icon: "🌐", bg_color: "#6366f1", text_color: "#ffffff" },
    { title: "GitHub",          url: "https://github.com",          icon: "💻", bg_color: "#1f2937", text_color: "#ffffff" },
    { title: "Twitter / X",     url: "https://twitter.com",         icon: "🐦", bg_color: "#000000", text_color: "#ffffff" },
    { title: "LinkedIn",        url: "https://linkedin.com",        icon: "💼", bg_color: "#0077b5", text_color: "#ffffff" },
    { title: "YouTube Channel", url: "https://youtube.com",         icon: "▶️", bg_color: "#ff0000", text_color: "#ffffff" },
    { title: "My Blog",         url: "https://dev.to",              icon: "✍️", bg_color: "#ffffff", text_color: "#000000" },
  ]

  sample_links.each_with_index do |link_attrs, i|
    link = user.links.find_or_create_by!(title: link_attrs[:title]) do |l|
      l.url        = link_attrs[:url]
      l.icon       = link_attrs[:icon]
      l.bg_color   = link_attrs[:bg_color]
      l.text_color = link_attrs[:text_color]
      l.position   = i
      l.active     = true
    end

    # Seed some fake clicks
    rand(0..50).times do
      LinkClick.create!(
        link:       link,
        ip_address: "192.168.#{rand(1..255)}.#{rand(1..255)}",
        user_agent: "Mozilla/5.0",
        clicked_at: rand(30).days.ago
      )
    end

    link.update_column(:click_count, link.link_clicks.count)
  end

  puts "  ✅ User: #{attrs[:email]} / password123 (#{user.links.count} links)"
end

puts "\n🎉 Seeding complete!"
puts "   Admin login:  admin@linkhub.app / password123"
puts "   Demo login:   john@example.com / password123"
puts "   Visit:        http://localhost:3000"
