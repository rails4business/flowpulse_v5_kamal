# Fonte di verità locale: la cartella fuori dall'app (repo privata) da cui si lavora in locale.
# Per ora l'app legge ancora config/*.yml: `sync_to_config!` copia lì i file della cartella, così il
# deploy li porta in produzione. Quando i lettori passeranno al DB, la copia in config/ non servirà più.
# Piano: backup_docs_flowpulse_5/docs/piano_fonte_di_verita_locale.md
class LocalDataSource
  DEFAULT_DIR = "../backup_docs_flowpulse_5/database_content_node_resources/flowpulse"
  STAMP = ".ultimo_allineamento.yml"

  # file nella cartella => file in config/
  FILES = {
    "nodes.yml" => "config/nodes.yml",
    "domains.yml" => "config/domains.yml",
    "metro_lines.yml" => "config/metro_lines.yml",
    "metro_maps.yml" => "config/metro_maps.yml"
  }.freeze

  Result = Struct.new(:copied, :unchanged, :backup_dir, keyword_init: true)

  class UnsyncedFolderError < StandardError; end

  def self.dir
    Pathname(ENV.fetch("FLOWPULSE_DATA_DIR", Rails.root.join(DEFAULT_DIR).to_s)).expand_path
  end

  def self.available?
    dir.directory?
  end

  def initialize(dir: self.class.dir, root: Rails.root)
    @dir = Pathname(dir)
    @root = Pathname(root)
  end

  attr_reader :dir

  def source_path(name) = dir.join(name)
  def config_path(name) = @root.join(FILES.fetch(name))

  def missing_files
    FILES.keys.reject { |name| source_path(name).file? }
  end

  # Data generale dell'ultimo allineamento tra cartella, config/ e DB locale (dati:sync o pulsante della mappa).
  def last_aligned_at
    data = YAML.safe_load(dir.join(STAMP).read, permitted_classes: [Time]) if dir.join(STAMP).file?
    Time.zone.parse(data["at"].to_s) if data.is_a?(Hash) && data["at"].present?
  end

  def last_aligned_by
    YAML.safe_load(dir.join(STAMP).read)["by"] if dir.join(STAMP).file?
  end

  def write_stamp!(by)
    dir.join(STAMP).write({ "at" => Time.current.iso8601, "by" => by }.to_yaml)
  end

  def differs_from_config?(name)
    !source_path(name).file? || !config_path(name).file? || source_path(name).read != config_path(name).read
  end

  # File della cartella modificati dopo l'ultimo allineamento e diversi da config/ (es. modifiche con l'AI
  # non ancora portate con dati:sync): il salvataggio dalla mappa non deve sovrascriverli.
  def unsynced_folder_files
    aligned_at = last_aligned_at
    FILES.keys.select do |name|
      source_path(name).file? && differs_from_config?(name) &&
        (aligned_at.nil? || source_path(name).mtime > aligned_at)
    end
  end

  # Ci sono modifiche (in config/ o nel DB della mappa) non ancora salvate nella cartella?
  def pending_changes?
    return true if FILES.keys.any? { |name| differs_from_config?(name) }

    aligned_at = last_aligned_at
    return true unless aligned_at

    [MetroMapPlacement, MetroLine, MetroMap, Node].any? { |model| model.maximum(:updated_at).to_i > aligned_at.to_i }
  end

  # Copia i file della cartella in config/. Un file di config/ che cambia viene prima salvato in
  # tmp/dati_sync/<data>/, così nessuna modifica fatta direttamente in config/ va persa.
  def sync_to_config!
    raise ArgumentError, "Cartella dati non trovata: #{dir}" unless dir.directory?
    raise ArgumentError, "Mancano nella cartella dati: #{missing_files.join(', ')}" if missing_files.any?

    result = Result.new(copied: [], unchanged: [], backup_dir: backup_dir)
    FILES.each_key do |name|
      if differs_from_config?(name)
        backup!(config_path(name), result.backup_dir)
        config_path(name).write(source_path(name).read)
        result.copied << FILES[name]
      else
        result.unchanged << FILES[name]
      end
    end
    finish(result)
  end

  # DB locale (posizioni, linee, mappe) + config/ → config/ e cartella. Usato dal pulsante della mappa.
  # I file della cartella e di config/ sostituiti vanno in tmp/dati_sync/<data>/.
  def save_from_database!
    raise ArgumentError, "Cartella dati non trovata: #{dir}" unless dir.directory?
    unsynced = unsynced_folder_files
    if unsynced.any?
      raise UnsyncedFolderError,
            "La cartella ha modifiche non ancora sincronizzate (#{unsynced.join(', ')}): lancia prima bin/rails dati:sync"
    end

    result = Result.new(copied: [], unchanged: [], backup_dir: backup_dir)
    {
      "nodes.yml" => MetroCatalogExporter.nodes_yaml(config_path("nodes.yml").read),
      "metro_lines.yml" => with_removed_slugs(MetroCatalogExporter.lines_yaml, config_path("metro_lines.yml")),
      "metro_maps.yml" => MetroCatalogExporter.maps_yaml
    }.each do |name, yaml|
      next if same_data?(yaml, config_path(name)) # stessi dati: si tengono file e commenti di oggi

      backup!(config_path(name), result.backup_dir)
      config_path(name).write(yaml)
    end

    FILES.each_key do |name|
      if differs_from_config?(name)
        backup!(source_path(name), result.backup_dir, prefix: "cartella_")
        source_path(name).write(config_path(name).read)
        result.copied << name
      else
        result.unchanged << name
      end
    end
    write_stamp!("mappa")
    finish(result)
  end

  private

  def backup_dir
    @root.join("tmp/dati_sync", Time.current.strftime("%Y%m%d-%H%M%S"))
  end

  def backup!(path, target_dir, prefix: "")
    return unless path.file?

    FileUtils.mkdir_p(target_dir)
    FileUtils.cp(path, target_dir.join("#{prefix}#{path.basename}"))
  end

  def finish(result)
    result.backup_dir = nil unless result.backup_dir.directory?
    result
  end

  def load_yaml(text)
    YAML.safe_load(text, aliases: true).to_h.fetch("development", {})
  end

  def same_data?(yaml, path)
    path.file? && load_yaml(yaml) == load_yaml(path.read)
  end

  # L'export delle linee non conosce removed_slugs: si conservano quelli del file di oggi.
  def with_removed_slugs(yaml, path)
    removed = path.file? ? Array(load_yaml(path.read)["removed_slugs"]) : []
    return yaml if removed.empty?

    data = YAML.safe_load(yaml, aliases: true)
    data.each_value { |env| env["removed_slugs"] = removed if env.is_a?(Hash) }
    data.to_yaml
  end
end
