import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["tag", "inputs"]
  static values = { selected: Array, fieldName: String }

  connect() {
    this.refresh()
  }

  toggle(event) {
    const value = event.currentTarget.dataset.value

    if (this.selectedValue.includes(value)) {
      this.selectedValue = this.selectedValue.filter(v => v !== value)
    } else {
      this.selectedValue = [...this.selectedValue, value]
    }

    this.refresh()
  }

  refresh() {
    this.tagTargets.forEach(tag => {
      const selected = this.selectedValue.includes(tag.dataset.value)
      tag.classList.toggle("bg-slate-900", selected)
      tag.classList.toggle("text-white", selected)
      tag.classList.toggle("border-slate-900", selected)
      tag.classList.toggle("bg-white", !selected)
      tag.classList.toggle("text-slate-600", !selected)
      tag.classList.toggle("border-slate-200", !selected)
    })

    this.inputsTarget.innerHTML = this.selectedValue
      .map(v => `<input type="hidden" name="${this.fieldNameValue}" value="${v}">`)
      .join("")
  }
}
