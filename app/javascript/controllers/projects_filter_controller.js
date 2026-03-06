import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["project"]

  filter(event) {
    event.preventDefault()
    const category = event.currentTarget.dataset.category
    
    // Highlight active card (optional but good for UX)
    this.updateActiveState(event.currentTarget)

    this.projectTargets.forEach(project => {
      const projectCategory = project.dataset.category
      if (category === "all" || projectCategory === category) {
        project.classList.remove("hidden")
        // Trigger a small reveal animation if possible
        project.style.opacity = "0"
        setTimeout(() => {
          project.style.opacity = "1"
          project.style.transition = "opacity 0.5s ease-in-out"
        }, 10)
      } else {
        project.classList.add("hidden")
      }
    })

    // Scroll to projects section
    document.getElementById("projects").scrollIntoView({ behavior: 'smooth' })
  }

  updateActiveState(clickedElement) {
    // Logic to highlight the selected service card
    // You can add border or background classes here
  }
}
