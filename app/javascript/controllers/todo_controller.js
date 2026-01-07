import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="todo"
export default class extends Controller {
  static targets = ["checkbox", "title"]

  toggle(event) {
    // Optimistic UI update
    const checkbox = this.checkboxTarget
    const title = this.titleTarget

    if (checkbox.checked) {
      title.classList.add("line-through", "text-white/50")
      title.classList.remove("text-white")
    } else {
      title.classList.remove("line-through", "text-white/50")
      title.classList.add("text-white")
    }
  }

  // Animation on delete
  delete(event) {
    event.preventDefault()

    if (confirm("Are you sure you want to delete this todo?")) {
      this.element.classList.add("opacity-0", "scale-95", "transform", "transition-all", "duration-300")
      
      setTimeout(() => {
        event.target.closest("form").requestSubmit()
      }, 300)
    }
  }
}


