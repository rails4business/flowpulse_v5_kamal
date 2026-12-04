module PercorsoIntegrato
  # Presentazione della sola scheda di fantasia: nessun dato personale viene salvato.
  class SheetAgenda
    attr_reader :activities, :professionals, :sessions, :week

    def initialize(sheet)
      @professionals = sheet.fetch("professionisti")
      people = professionals.index_by { |person| person.fetch("id") }
      @activities = sheet.fetch("attivita").map do |activity|
        activity.merge("professionista" => people.fetch(activity.fetch("professionista_id")).fetch("nome"))
      end
      by_id = activities.index_by { |activity| activity.fetch("id") }
      @sessions = sheet.fetch("sedute").sort_by { |session| session.fetch("data") }.map do |session|
        session.merge("attivita" => by_id.fetch(session.fetch("attivita_id")))
      end
      @week = sheet.fetch("autonomia").fetch("settimana").map do |day|
        day.merge("attivita" => day.fetch("attivita").map { |id| by_id.fetch(id) })
      end
    end

    def activities_for(professional)
      activities.select { |activity| activity.fetch("professionista_id") == professional.fetch("id") }
    end

    def plans_for(professional)
      by_id = activities_for(professional).index_by { |activity| activity.fetch("id") }
      professional.fetch("voci_programma").map do |plan|
        plan.merge("attivita" => plan.fetch("attivita").map { |id| by_id.fetch(id) })
      end
    end

    # Una riga per ogni seduta della voce: prima quelle fissate (in ordine di data), poi nil per quelle da fissare.
    def slots_for(plan)
      ids = plan.fetch("attivita").map { |activity| activity.fetch("id") }
      fixed = sessions.select { |session| ids.include?(session.fetch("attivita_id")) }
      fixed + Array.new([plan.fetch("quantita", 0) - fixed.size, 0].max)
    end

    def weekdays_for(activity)
      week.select { |day| day.fetch("attivita").any? { |item| item.fetch("id") == activity.fetch("id") } }
        .map { |day| day.fetch("giorno") }
    end
  end
end
