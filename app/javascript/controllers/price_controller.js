import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["total"]

  connect() {
    this.activitiesContainer = this.element.querySelector("[id^='days_itinerary_']")
    this.observer = new MutationObserver(() => this.calculate())
    this.boundCalculate = () => requestAnimationFrame(() => this.calculate())
    this.boundStreamRender = (event) => {
      const originalRender = event.detail.render

      event.detail.render = (streamElement) => {
        originalRender(streamElement)
        requestAnimationFrame(() => this.calculate())
      }
    }

    if (this.activitiesContainer) {
      this.observer.observe(this.activitiesContainer, {
        childList: true,
        subtree: true,
        attributes: true,
        attributeFilter: ["data-value"]
      })
    }

    document.addEventListener("turbo:render", this.boundCalculate)
    document.addEventListener("turbo:frame-load", this.boundCalculate)
    document.addEventListener("turbo:before-stream-render", this.boundStreamRender)

    this.calculate()
  }

  disconnect() {
    this.observer?.disconnect()
    document.removeEventListener("turbo:render", this.boundCalculate)
    document.removeEventListener("turbo:frame-load", this.boundCalculate)
    document.removeEventListener("turbo:before-stream-render", this.boundStreamRender)
  }

  calculate() {
    const priceElements = this.element.querySelectorAll("[data-price-target='price']")

    const total = Array.from(priceElements).reduce((sum, el) => {
      const value = Number.parseFloat(el.dataset.value)
      return sum + (Number.isNaN(value) ? 0 : value)
    }, 0)

    const formattedTotal = total.toFixed(2)
    if (this.totalTarget.textContent !== formattedTotal) {
      this.totalTarget.textContent = formattedTotal
    }
  }
}
