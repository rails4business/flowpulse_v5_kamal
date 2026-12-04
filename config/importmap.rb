# Pin npm packages by running ./bin/importmap

pin "application"
pin "@hotwired/turbo-rails", to: "turbo.min.js"
pin "@hotwired/stimulus", to: "stimulus.min.js"
pin "@hotwired/stimulus-loading", to: "stimulus-loading.js"
pin_all_from "app/javascript/controllers", under: "controllers", preload: false
pin "sortablejs"
pin "cytoscape", to: "https://cdn.jsdelivr.net/npm/cytoscape@3.33.1/dist/cytoscape.esm.min.mjs"
pin "radial_sector_layout", to: "lib/radial_sector_layout.js"
pin "metro_schematic_layout", to: "lib/metro_schematic_layout.js"
pin "sheet_agenda_filters", to: "lib/sheet_agenda_filters.js"
pin "lexxy", to: "lexxy.js", preload: true
pin "@rails/activestorage", to: "activestorage.esm.js"
