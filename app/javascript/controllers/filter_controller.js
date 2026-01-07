import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="filter"
export default class extends Controller {
  static targets = ["input", "item"]

  filter() {
    const query = this.inputTarget.value.toLowerCase()

    this.itemTargets.forEach(item => {
      const title = item.dataset.title?.toLowerCase() || ""
      const description = item.dataset.description?.toLowerCase() || ""

      if (title.includes(query) || description.includes(query)) {
        item.classList.remove("hidden")
      } else {
        item.classList.add("hidden")
      }
    })
  }

  clear() {
    this.inputTarget.value = ""
    this.filter()
  }
}


