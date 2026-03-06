import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["menu"]
  static classes = ["hidden", "visible"]

  toggle() {
    if (this.menuTarget.classList.contains(this.hiddenClass)) {
      this.menuTarget.classList.remove(this.hiddenClass)
      this.menuTarget.classList.add(this.visibleClass)
    } else {
      this.menuTarget.classList.add(this.hiddenClass)
      this.menuTarget.classList.remove(this.visibleClass)
    }
  }
}
