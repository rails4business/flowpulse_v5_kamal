import assert from "node:assert/strict"
import test from "node:test"
import { emptyAgendaFilters, matchesAgendaFilters, updateAgendaFilter } from "../../app/javascript/lib/sheet_agenda_filters.js"

const records = [
  { professional: "laura", mode: "professionista", scope: "patologia", areas: "recupero movimento" },
  { professional: "laura", mode: "autonomia", scope: "benessere", areas: "movimento" },
  { professional: "paolo", mode: "autonomia", scope: "educazione", areas: "ascolto" }
]
const visible = filters => records.filter(record => matchesAgendaFilters(record, filters))

test("initial filters show all activities", () => {
  assert.deepEqual(visible(emptyAgendaFilters()), records)
})

test("activity mode and prescribing professional remain separate", () => {
  const filters = emptyAgendaFilters()
  updateAgendaFilter(filters, "professional", "laura")
  updateAgendaFilter(filters, "mode", "autonomia")
  assert.deepEqual(visible(filters), [records[1]])
  updateAgendaFilter(filters, "mode", "professionista")
  assert.equal(filters.professional, "laura")
  assert.deepEqual(visible(filters), [records[0]])
})

test("multiple choices combine with OR while different filter groups combine with AND", () => {
  const filters = emptyAgendaFilters()
  updateAgendaFilter(filters, "scopes", "patologia")
  updateAgendaFilter(filters, "scopes", "educazione")
  updateAgendaFilter(filters, "areas", "recupero")
  updateAgendaFilter(filters, "areas", "ascolto")
  assert.deepEqual(visible(filters), [records[0], records[2]])
  updateAgendaFilter(filters, "professional", "paolo")
  assert.deepEqual(visible(filters), [records[2]])
})

test("a selected choice toggles off and All clears only its own group", () => {
  const filters = emptyAgendaFilters()
  updateAgendaFilter(filters, "scopes", "benessere")
  updateAgendaFilter(filters, "areas", "movimento")
  updateAgendaFilter(filters, "areas", "recupero")
  updateAgendaFilter(filters, "areas", "recupero")
  assert.deepEqual([...filters.areas], ["movimento"])
  updateAgendaFilter(filters, "areas", "")
  assert.equal(filters.areas.size, 0)
  assert.deepEqual(visible(filters), [records[1]])
})

test("incompatible filters yield an empty result and reset restores every activity", () => {
  const filters = emptyAgendaFilters()
  updateAgendaFilter(filters, "professional", "paolo")
  updateAgendaFilter(filters, "scopes", "patologia")
  assert.deepEqual(visible(filters), [])
  assert.deepEqual(visible(emptyAgendaFilters()), records)
})
