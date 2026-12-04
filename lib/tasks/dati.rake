namespace :dati do
  desc "Fonte locale → config/ → DB locale: nodi, domini, linee e mappe (solo in locale)"
  task sync: :environment do
    abort "dati:sync si esegue soltanto in locale (development)" unless Rails.env.development?

    source = LocalDataSource.new
    puts "Cartella dati: #{source.dir}"
    result = source.sync_to_config!
    result.copied.each { |path| puts "  aggiornato #{path}" }
    result.unchanged.each { |path| puts "  invariato  #{path}" }
    puts "  copia dei file sostituiti: #{result.backup_dir}" if result.backup_dir

    # Stesso ordine del deploy (deploy:sync_catalogs), senza contenuti e skill.
    node_catalog = NodeCatalog.from_config
    nodes = node_catalog.import!(remove_configured: false)
    Domain.import_from_config!
    lines = MetroLineCatalog.from_config.import!
    maps = MetroMapCatalog.from_config.import!
    removed = node_catalog.remove_configured!
    source.write_stamp!("dati:sync")
    puts "DB locale: #{nodes.nodes} nodi, #{Domain.count} domini, #{lines.lines} linee, " \
         "#{maps.maps} mappe, #{maps.placements} posizioni; rimossi #{removed} nodi obsoleti."
  end

  desc "Mostra la cartella dati e se i file coincidono con config/"
  task status: :environment do
    source = LocalDataSource.new
    puts "Cartella dati: #{source.dir} #{source.dir.directory? ? '' : '(NON TROVATA)'}"
    aligned_at = source.last_aligned_at
    puts "Ultimo allineamento: #{aligned_at ? "#{aligned_at.strftime('%d/%m/%Y %H:%M')} (#{source.last_aligned_by})" : 'mai'}"
    puts "Modifiche non ancora salvate nella cartella: #{source.pending_changes? ? 'sì' : 'no'}"
    LocalDataSource::FILES.each do |name, target|
      from = source.source_path(name)
      to = Rails.root.join(target)
      state = if !from.file? then "manca nella cartella"
              elsif !to.file? then "manca in config/"
              elsif from.read == to.read then "uguale"
              else "DIVERSO"
              end
      puts "  #{name.ljust(16)} #{state}"
    end
  end
end
