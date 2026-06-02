import { Controller } from "@hotwired/stimulus"

// Toggles dark/light mode and persists to cookie + DB via fetch
export default class extends Controller {
  connect() {
    // Ensure initial state is correct
    this.applyTheme(this.currentTheme)
  }

  toggle() {
    const newTheme = this.currentTheme === "dark" ? "light" : "dark"
    this.applyTheme(newTheme)

    // Persist in cookie
    document.cookie = `theme=${newTheme};path=/;max-age=31536000`

    // Persist to DB if logged in
    const csrfToken = document.querySelector('meta[name="csrf-token"]')?.content
    if (csrfToken) {
      fetch("/settings", {
        method: "PATCH",
        headers: {
          "Content-Type": "application/json",
          "X-CSRF-Token": csrfToken,
          "Accept": "application/json"
        },
        body: JSON.stringify({ user: { theme: newTheme } })
      }).catch(() => {}) // Silently fail if not logged in
    }
  }

  applyTheme(theme) {
    const html = document.documentElement
    if (theme === "dark") {
      html.classList.add("dark")
    } else {
      html.classList.remove("dark")
    }
  }

  get currentTheme() {
    return document.documentElement.classList.contains("dark") ? "dark" : "light"
  }
}
