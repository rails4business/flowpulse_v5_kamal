import { Controller } from "@hotwired/stimulus"
import { emptyAgendaFilters, matchesAgendaFilters, updateAgendaFilter } from "sheet_agenda_filters"

// Filtri del Calendario: nascondono le righe che non corrispondono e le voci di programma rimaste vuote.
export default class extends Controller {
  static targets = ["control", "professional", "reset", "record", "group", "summary", "empty", "more"]

  connect() {
    this.filters = emptyAgendaFilters()
    this.render()
  }

  filter(event) {
    const { filter, value } = event.currentTarget.dataset
    updateAgendaFilter(this.filters, filter, value)
    this.render()
  }

  professionalChanged(event) {
    updateAgendaFilter(this.filters, "professional", event.currentTarget.value)
    this.render()
  }

  reset() {
    this.filters = emptyAgendaFilters()
    this.moreTargets.forEach(details => { details.open = false })
    this.render()
  }

  render() {
    const filters = this.filters
    this.controlTargets.forEach(control => {
      const { filter, value } = control.dataset
      const selected = filter === "mode" ? filters.mode === value :
        (value ? filters[filter].has(value) : filters[filter].size === 0)
      control.setAttribute("aria-pressed", String(selected))
    })
    this.professionalTargets.forEach(select => { select.value = filters.professional })
    const active = filters.mode !== "tutti" || filters.professional || filters.scopes.size || filters.areas.size
    this.resetTargets.forEach(button => { button.disabled = !active })
    if (filters.areas.size) this.moreTargets.forEach(details => { details.open = true })

    this.recordTargets.forEach(record => { record.hidden = !matchesAgendaFilters(record.dataset, filters) })
    this.groupTargets.forEach(group => { group.hidden = !this.hasVisibleRecords(group) })

    const fixed = this.count("calendar-session")
    const open = this.count("calendar-slot")
    const undated = this.count("calendar-activity")
    this.summaryTargets.forEach(summary => {
      summary.textContent = `${fixed} sedut${fixed === 1 ? "a" : "e"} fissat${fixed === 1 ? "a" : "e"} · ${open} da fissare · ${undated} attività in autonomia`
    })
    this.emptyTargets.forEach(empty => { empty.hidden = fixed + open + undated > 0 })
  }

  hasVisibleRecords(element) {
    return [...element.querySelectorAll('[data-sheet-agenda-target~="record"]')].some(record => !record.hidden)
  }

  count(kind) {
    return this.recordTargets.filter(record => record.dataset.kind === kind && !record.hidden).length
  }
}
