import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static classes = ["hidden", "visible"]

  connect() {
    this.observer = new IntersectionObserver(
      (entries) => {
        entries.forEach((entry) => {
          if (entry.isIntersecting) {
            // Apply visible classes
            this.element.classList.remove(...this.hiddenClasses)
            this.element.classList.add(...this.visibleClasses)
            // Stop observing once revealed
            this.observer.unobserve(this.element)
          }
        })
      },
      {
        threshold: 0.15, // Trigger when 15% visible
        rootMargin: "0px 0px -50px 0px" // Trigger slightly before it comes into view
      }
    )

    // Add initial hidden classes to element
    this.element.classList.add(...this.hiddenClasses)
    this.element.classList.remove(...this.visibleClasses)
    
    // Start observing
    this.observer.observe(this.element)
  }

  disconnect() {
    if (this.observer) {
      this.observer.disconnect()
    }
  }
}
