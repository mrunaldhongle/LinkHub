import { Controller } from "@hotwired/stimulus"

// Auto-dismisses flash messages after 5 seconds
export default class extends Controller {
  connect() {
    this.timeout = setTimeout(() => this.dismiss(), 5000)
  }

  disconnect() {
    clearTimeout(this.timeout)
  }

  dismiss() {
    this.element.style.transition = "opacity 0.3s ease, transform 0.3s ease"
    this.element.style.opacity    = "0"
    this.element.style.transform  = "translateY(-8px)"
    setTimeout(() => this.element.remove(), 300)
  }
}
