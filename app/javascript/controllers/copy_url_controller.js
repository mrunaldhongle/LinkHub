import { Controller } from "@hotwired/stimulus"

// Copies a URL to clipboard and shows a toast notification
export default class extends Controller {
  static values = { value: String }

  async copy() {
    try {
      await navigator.clipboard.writeText(this.valueValue)
      this.showToast("✅ Profile URL copied!", "success")
    } catch (err) {
      this.showToast("❌ Could not copy", "error")
    }
  }

  showToast(message, type = "success") {
    const container = document.getElementById("toast-container")
    if (!container) return

    const toast = document.createElement("div")
    toast.className = `pointer-events-auto flex items-center gap-3 px-5 py-4 rounded-2xl shadow-2xl text-sm font-medium text-white animate-slide-up ${
      type === "success" ? "bg-emerald-500" : "bg-red-500"
    }`
    toast.textContent = message

    container.appendChild(toast)
    setTimeout(() => toast.remove(), 3000)
  }
}
