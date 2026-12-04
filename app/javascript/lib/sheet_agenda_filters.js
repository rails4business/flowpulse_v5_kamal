export function emptyAgendaFilters() {
  return { mode: "tutti", professional: "", scopes: new Set(), areas: new Set() }
}

export function matchesAgendaFilters(record, filters) {
  const areas = (record.areas || "").split(" ")
  return (filters.mode === "tutti" || record.mode === filters.mode) &&
    (!filters.professional || record.professional === filters.professional) &&
    (filters.scopes.size === 0 || filters.scopes.has(record.scope)) &&
    (filters.areas.size === 0 || areas.some(area => filters.areas.has(area)))
}

export function updateAgendaFilter(filters, key, value) {
  if (key === "mode" || key === "professional") {
    filters[key] = value
  } else if (key === "scopes" || key === "areas") {
    if (!value) filters[key].clear()
    else if (filters[key].has(value)) filters[key].delete(value)
    else filters[key].add(value)
  }
}
