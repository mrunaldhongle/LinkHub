import { Controller } from "@hotwired/stimulus"

// Drag-and-drop sortable for link reordering using native HTML5 drag API
export default class extends Controller {
  static values = { url: String }

  connect() {
    this.setupDragAndDrop()
  }

  setupDragAndDrop() {
    const items = this.element.querySelectorAll("[data-sortable-id]")
    items.forEach(item => {
      item.setAttribute("draggable", true)
      item.addEventListener("dragstart", this.dragStart.bind(this))
      item.addEventListener("dragover",  this.dragOver.bind(this))
      item.addEventListener("drop",      this.drop.bind(this))
      item.addEventListener("dragend",   this.dragEnd.bind(this))
    })
  }

  dragStart(event) {
    this.draggedItem = event.currentTarget
    event.dataTransfer.effectAllowed = "move"
    event.dataTransfer.setData("text/plain", this.draggedItem.dataset.sortableId)
    setTimeout(() => this.draggedItem.classList.add("opacity-40", "scale-95"), 0)
  }

  dragOver(event) {
    event.preventDefault()
    event.dataTransfer.dropEffect = "move"
    const target = event.currentTarget
    if (target !== this.draggedItem) {
      target.classList.add("ring-2", "ring-brand-300", "bg-brand-50")
    }
  }

  drop(event) {
    event.preventDefault()
    const target = event.currentTarget
    target.classList.remove("ring-2", "ring-brand-300", "bg-brand-50")

    if (target !== this.draggedItem) {
      const items = [...this.element.querySelectorAll("[data-sortable-id]")]
      const fromIndex = items.indexOf(this.draggedItem)
      const toIndex   = items.indexOf(target)

      if (fromIndex < toIndex) {
        target.after(this.draggedItem)
      } else {
        target.before(this.draggedItem)
      }

      this.saveOrder()
    }
  }

  dragEnd(event) {
    event.currentTarget.classList.remove("opacity-40", "scale-95")
    this.element.querySelectorAll("[data-sortable-id]").forEach(item => {
      item.classList.remove("ring-2", "ring-brand-300", "bg-brand-50")
    })
  }

  saveOrder() {
    const ids = [...this.element.querySelectorAll("[data-sortable-id]")]
      .map(el => el.dataset.sortableId)

    fetch(this.urlValue, {
      method: "PATCH",
      headers: {
        "Content-Type": "application/json",
        "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]').content
      },
      body: JSON.stringify({ link_ids: ids })
    })
  }
}
