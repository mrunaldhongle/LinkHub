import { Controller } from "@hotwired/stimulus"

// Debounced search — submits the form 400ms after the user stops typing
export default class extends Controller {
  connect() {
    this.timeout = null
  }

  submit() {
    clearTimeout(this.timeout)
    this.timeout = setTimeout(() => {
      this.element.closest("form")?.requestSubmit()
    }, 400)
  }
}
