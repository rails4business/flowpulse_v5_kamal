Rails.application.routes.draw do
  mount Rails4bAiFlow::Engine => "/rails4b_ai_flow" if Rails.env.development?
  get "posturacorrettastart", to: "posturacorrettastart#index"
  get "posturacorrettastart/primo_mese", to: "posturacorrettastart#one_month", as: :posturacorrettastart_primo_mese
  get "posturacorrettastart/primo_mese/:chapter", to: "posturacorrettastart#one_month", as: :posturacorrettastart_primo_mese_chapter
  get "posturacorrettastart/1mese", to: redirect("/posturacorrettastart/primo_mese", status: 301)
  resource :session
  resource :brand_access_request, path: "accesso/richiesta", only: %i[new create]
  resources :public_brand_requests, path: "richieste", only: :create
  get "email-verification/sent", to: "email_verifications#sent", as: :email_verification_sent
  get "email-verification/:token", to: "email_verifications#show", as: :email_verification
  patch "email-verification/:token", to: "email_verifications#update"
  resources :brand_invitations, only: %i[create]
  get "brand-invitations/:token", to: "brand_invitations#show", as: :brand_invitation
  resource :site_selection, only: :create
  resources :users, only: %i[new create]
  resources :passwords, param: :token
  get "sitemap.xml", to: "sitemaps#show", defaults: { format: :xml }
  get "robots.txt", to: "robots#show", defaults: { format: :text }
  get "llms.txt", to: "llms#show", defaults: { format: :text }
  get "resources/:id/:slug", to: "public_skill_products#show", as: :public_skill_product,
      constraints: { id: /\d+/, slug: /[a-z0-9]+(?:-[a-z0-9]+)*/ }

  namespace :api do
    namespace :v1 do
      resource :domain, only: :show
      resources :nodes, only: %i[index show], param: :slug
      resources :resources, only: %i[index show]
    end
  end
  get "manifest.json" => "pwa#manifest", as: :pwa_manifest
  get "service-worker.js" => "pwa#service_worker", as: :pwa_service_worker
  get "offline" => "pwa#offline", as: :pwa_offline
  get "posturacorretta/manifest.json" => "pwa#manifest", as: :posturacorretta_pwa_manifest
  get "posturacorretta/service-worker.js" => "pwa#service_worker", as: :posturacorretta_pwa_service_worker
  get "posturacorretta/offline" => "pwa#offline", as: :posturacorretta_pwa_offline

  # Public Routes
  constraints ->(request) { %w[ilgiardinodelcorpo.it www.ilgiardinodelcorpo.it].include?(request.host) } do
    get "/", to: "landing#giardino_del_corpo", as: :giardino_del_corpo_domain_root
  end
  root "domains#show"
  get ":locale", to: "domains#show", as: :localized_domain_root,
      constraints: { locale: /it|en|fr|de|es/ }
  resources :nodes, only: %i[show edit]
  get "percorso-posturacorretta" => "posturacorretta/learning#index", as: :percorso_posturacorretta
  get "eventi" => "public_events#index", as: :eventi
  get "eventi/:id" => "public_events#show", as: :evento
  get "esperienze" => redirect("/eventi", status: 301), as: :esperienze
  get "esperienze/:id" => redirect("/eventi/%{id}", status: 301), as: :esperienza
  get "flowpulse" => "landing#flowpulse", as: :flowpulse
  get "stato-di-salute" => "landing#stato_di_salute", as: :stato_di_salute
  get "stato-di-salute/corso" => "landing#stato_di_salute_course", as: :stato_di_salute_course
  get "stato-di-salute/corso/:capitolo" => "landing#stato_di_salute_course", as: :stato_di_salute_course_chapter,
      constraints: { capitolo: /[a-z0-9]+(?:-[a-z0-9]+)*/ }
  get "stato-di-salute/about" => "landing#stato_di_salute_about", as: :stato_di_salute_about
  get "stato_di_salute" => redirect("/stato-di-salute", status: 301)
  get "generaimpresa/brand/inside-adventure" => "landing#inside_adventure", as: :inside_adventure
  get "flowpulse/inside-adventure" => redirect("/generaimpresa/brand/inside-adventure", status: 301)
  get "flowpulse/progetti" => redirect("/flowpulse/rete/globale?vista=brand", status: 301), as: :flowpulse_projects
  get "flowpulse/professionisti" => redirect("/flowpulse/rete/globale?vista=professional", status: 301), as: :flowpulse_professionals
  get "flowpulse/rete" => "flowpulse/network#show", as: :flowpulse_network
  get "flowpulse/rete/globale" => "flowpulse/network#global", as: :flowpulse_global_network
  get "flowpulse/rete/globale/corsie" => "flowpulse/network#lanes", as: :flowpulse_network_lanes_root
  get "flowpulse/rete/globale/corsie/primo-incontro-kinesiologia-applicata" =>
      redirect("/flowpulse/rete/globale/corsie/introduzione-alla-kinesiologia-applicata", status: 301)
  get "flowpulse/rete/globale/corsie/:node" => "flowpulse/network#lanes",
      as: :flowpulse_network_lanes,
      constraints: { node: /[a-z0-9]+(?:-[a-z0-9]+)*/ }
  # Luoghi fisici di tutta la rete (piano contenuti, punto 12); ogni dominio mostra solo i suoi.
  scope "flowpulse/rete", as: :flowpulse do
    resources :places, path: "luoghi", controller: "admin/places", only: %i[index new create edit update] do
      resources :place_domains, path: "domini", controller: "admin/place_domains", only: %i[create update destroy]
    end
  end
  get "flowpulse/rete/metropolitana/:hostname" => "admin/metro_maps#show",
      as: :flowpulse_metro_map,
      format: false,
      constraints: { hostname: /[^\/]+/ }
  patch "flowpulse/rete/metropolitana/:hostname/posizioni" => "admin/metro_maps#update_positions",
      as: :flowpulse_metro_map_positions,
      format: false,
      constraints: { hostname: /[^\/]+/ }
  post "flowpulse/rete/metropolitana/:hostname/linee" => "admin/metro_maps#create_line",
      as: :flowpulse_metro_map_lines,
      constraints: { hostname: /[^\/]+/ }
  post "flowpulse/rete/metropolitana/:hostname/ponti" => "admin/metro_maps#create_bridge",
      as: :flowpulse_metro_map_bridges,
      constraints: { hostname: /[^\/]+/ }
  post "flowpulse/rete/metropolitana/:hostname/nodi" => "admin/metro_maps#create_node",
      as: :flowpulse_metro_map_nodes,
      constraints: { hostname: /[^\/]+/ }
  delete "flowpulse/rete/metropolitana/:hostname/ponti/:id" => "admin/metro_maps#destroy_bridge",
      as: :flowpulse_metro_map_bridge,
      constraints: { hostname: /[^\/]+/ }
  patch "flowpulse/rete/metropolitana/:hostname/genitore" => "admin/metro_maps#update_parent",
      as: :flowpulse_metro_map_parent,
      constraints: { hostname: /[^\/]+/ }
  post "flowpulse/rete/metropolitana/:hostname/fonte-locale" => "admin/metro_maps#save_local_source",
      as: :flowpulse_metro_map_local_source,
      constraints: { hostname: /[^\/]+/ }
  get "flowpulse/rete/metropolitana/:hostname/esporta/:catalog" => "admin/metro_maps#export_catalog",
      as: :flowpulse_metro_map_export,
      constraints: { hostname: /[^\/]+/, catalog: /map|lines|nodes/ }
  get "flowpulse/rete/globale/centralita/:modalita/primo-incontro-kinesiologia-applicata" =>
      redirect("/flowpulse/rete/globale/centralita/%{modalita}/introduzione-alla-kinesiologia-applicata", status: 301),
      constraints: { modalita: /only|all/ }
  get "flowpulse/rete/globale/centralita/:modalita/:node" => "flowpulse/network#automatic",
      as: :flowpulse_automatic_network_node,
      constraints: { modalita: /only|all/, node: /[a-z0-9]+(?:-[a-z0-9]+)*/ }
  get "flowpulse/rete/globale/centralita" => "flowpulse/network#automatic",
      as: :flowpulse_automatic_network, defaults: { legacy_centrality: true }
  delete "flowpulse/rete/globale/nodes/:id" => "flowpulse/network#destroy_node", as: :flowpulse_global_network_node
  get "flowpulse/sviluppo" => "flowpulse/development#index", as: :flowpulse_development
  get "flowpulse/sviluppo/:slug" => "flowpulse/development#show", as: :flowpulse_development_entry,
      constraints: { slug: /[a-z0-9]+(?:-[a-z0-9]+)*/ }
  get "flowpulse/contenuti" => "landing#flowpulse_contents", as: :flowpulse_contents
  get "flowpulse/contenuti/:slug" => "landing#flowpulse_content", as: :flowpulse_content
  get "changelog" => "changelog#index", as: :changelog
  get "changelog/aggiornamenti/:slug" => "changelog#show", as: :changelog_entry
  get "changelog/:brand/aggiornamenti/:slug" => "changelog#show", as: :brand_changelog_entry,
      constraints: { brand: /[a-z0-9]+(?:-[a-z0-9]+)*/ }
  get "changelog/:brand" => "changelog#index", as: :brand_changelog,
      constraints: { brand: /[a-z0-9]+(?:-[a-z0-9]+)*/ }
  get "rails4b" => "landing#rails4b", as: :rails4b
  get "rails4b/percorsi/:slug" => "landing#rails4b_track", as: :rails4b_track
  get "rails4b/contenuti" => "landing#rails4b_contents", as: :rails4b_contents
  get "rails4b/idee" => "landing#rails4b_ideas", as: :rails4b_ideas
  get "rails4b/contenuti/:slug" => "landing#rails4b_content", as: :rails4b_content
  scope path: "rails4b", as: :rails4b do
    resources :problems,
      path: "problemi",
      controller: "brands/rails4business/problem_solving_cycles",
      only: %i[index show create update]
    resources :skills,
      path: "skills",
      controller: "brands/rails4business/reusable_skills",
      only: %i[index show create update] do
        resources :products,
          path: "prodotti",
          controller: "brands/rails4business/skill_products",
          only: %i[show create update]
      end
  end
  # Radioestesia e Benessere is a personal Brand incubated by GeneraImpresa.
  # Keep the complete minisite under the Brand path instead of exposing a
  # second, generic Brand page.
  get "generaimpresa/brand/radioestesia" => "landing#radioestesia", as: :radioestesia
  get "generaimpresa/brand/radioestesia/changelog" => "changelog#index", defaults: { brand: "radioestesia", brand_preview: "1" }, as: :radioestesia_changelog
  get "generaimpresa/brand/radioestesia/changelog/:slug" => "changelog#show", defaults: { brand: "radioestesia", brand_preview: "1" }, as: :radioestesia_changelog_entry,
      constraints: { slug: /[a-z0-9]+(?:-[a-z0-9]+)*/ }
  get "generaimpresa/brand/radioestesia/contenuti/:slug" => "landing#radioestesia_content", as: :radioestesia_content
  get "generaimpresa/brand/radioestesia/:page" => "landing#radioestesia", as: :radioestesia_page,
      constraints: { page: /chi-sono|percorsi|percorso-evoluzione-personale|mappa-energetica-degli-alimenti|riequilibrio-radiestesico|rimozione-blocchi-e-credenze-limitanti|contatti|contenuti|eventi/ }
  get "flowpulse/radioestesia" => redirect("/generaimpresa/brand/radioestesia", status: 301)
  get "flowpulse/radioestesia/changelog" => redirect("/generaimpresa/brand/radioestesia/changelog", status: 301)
  get "flowpulse/radioestesia/changelog/:slug" => redirect("/generaimpresa/brand/radioestesia/changelog/%{slug}", status: 301)
  get "flowpulse/radioestesia/contenuti/:slug" => redirect("/generaimpresa/brand/radioestesia/contenuti/%{slug}", status: 301)
  get "flowpulse/radioestesia/:page" => redirect("/generaimpresa/brand/radioestesia/%{page}", status: 301),
      constraints: { page: /chi-sono|percorsi|percorso-evoluzione-personale|mappa-energetica-degli-alimenti|riequilibrio-radiestesico|rimozione-blocchi-e-credenze-limitanti|contatti|contenuti|eventi/ }
  get "posturacorretta/radioestesia" => redirect("/generaimpresa/brand/radioestesia", status: 301)
  get "posturacorretta/radioestesia/contenuti/:slug" => redirect("/generaimpresa/brand/radioestesia/contenuti/%{slug}", status: 301)
  get "posturacorretta/radioestesia/:page" => redirect("/generaimpresa/brand/radioestesia/%{page}", status: 301),
      constraints: { page: /chi-sono|percorsi|percorso-evoluzione-personale|mappa-energetica-degli-alimenti|riequilibrio-radiestesico|rimozione-blocchi-e-credenze-limitanti|contatti|contenuti|eventi/ }
  get "cantachetipassa" => "landing#cantachetipassa", as: :cantachetipassa
  get "cantachetipassa/musica/fisarmonica/casa-di-riposo-2066" => "landing#cantachetipassa_retirement_home", as: :cantachetipassa_retirement_home
  get "cantachetipassa/musica/fisarmonica(/:page)" => "landing#cantachetipassa_accordion",
      as: :cantachetipassa_accordion,
      constraints: { page: /cambieri|anzaghi|tecnica|canzoni|fonti|contenuti/ }
  get "igieneposturale" => "landing#igieneposturale", as: :igieneposturale
  get "il-giardino-del-corpo" => "landing#giardino_del_corpo", as: :giardino_del_corpo
  get "giardino-del-corpo" => redirect("/il-giardino-del-corpo", status: 301)
  direct(:il_giardino_del_corpo) { "/il-giardino-del-corpo" }
  get "percorso-integrato" => "brands/percorso_integrato#index", as: :percorso_integrato
  get "percorso-integrato/about" => "brands/percorso_integrato#about", as: :percorso_integrato_about
  get "percorso-integrato/linee-guida" => "brands/percorso_integrato#guidelines", as: :percorso_integrato_guidelines
  get "percorso-integrato/modello" => "brands/percorso_integrato#model", as: :percorso_integrato_model
  get "percorso-integrato/corso" => "brands/percorso_integrato#course", as: :percorso_integrato_course
  get "percorso-integrato/corso/:capitolo" => "brands/percorso_integrato#course", as: :percorso_integrato_course_chapter,
      constraints: { capitolo: /[a-z0-9]+(?:-[a-z0-9]+)*/ }
  get "corpo-e-coscienza" => "brands/corpo_e_coscienza#index", as: :corpo_e_coscienza
  get "corpo-e-coscienza/profilo" => "brands/corpo_e_coscienza#profile", as: :corpo_e_coscienza_profile
  get "corpo-e-coscienza/privacy" => "brands/corpo_e_coscienza#privacy", as: :corpo_e_coscienza_privacy
  get "corpo-e-coscienza/localita" => "brands/corpo_e_coscienza#locations", as: :corpo_e_coscienza_locations
  post "corpo-e-coscienza/richieste" => "brands/corpo_e_coscienza#create_request", as: :corpo_e_coscienza_requests
  get "percorso-integrato/docs" => "brands/percorso_integrato#docs", as: :percorso_integrato_docs
  get "percorso-integrato/professionisti" => "brands/percorso_integrato#professionals", as: :percorso_integrato_professionals
  get "percorso-integrato/professionisti/:slug/schede/:material" => "brands/percorso_integrato#professional_material", as: :percorso_integrato_professional_material
  get "percorso-integrato/professionisti/:slug/schede/:material/esercizi/:position" => "brands/percorso_integrato#professional_exercise", as: :percorso_integrato_professional_exercise
  get "percorso-integrato/professionisti/:slug/schede/:material/immagini/:position" => "brands/percorso_integrato#professional_material_image", as: :percorso_integrato_professional_material_image
  get "percorso-integrato/professionisti/:slug" => "brands/percorso_integrato#professional", as: :percorso_integrato_professional
  get "percorso-integrato/centri" => "brands/percorso_integrato#places", as: :percorso_integrato_centers
  get "percorso-integrato/luoghi" => "brands/percorso_integrato#places", as: :percorso_integrato_places
  get "percorso-integrato/servizi" => "brands/percorso_integrato#services", as: :percorso_integrato_services
  get "percorso-integrato/comuni" => "brands/percorso_integrato#municipalities", as: :percorso_integrato_municipalities
  get "percorso-integrato/comuni/:slug" => "brands/percorso_integrato#municipality", as: :percorso_integrato_municipality
  get "percorso-integrato/comuni/:slug/professionisti" => "brands/percorso_integrato#municipality_professionals", as: :percorso_integrato_municipality_professionals
  get "percorso-integrato/comuni/:slug/strutture-libere" => "brands/percorso_integrato#municipality_professionals", as: :percorso_integrato_municipality_spaces
  get "markpostura" => "landing#markpostura", as: :markpostura
  get "markpostura/presentazione" => "landing#markpostura_presentation", as: :markpostura_presentation
  get "markpostura/timeline" => "landing#markpostura_timeline", as: :markpostura_timeline
  get "markpostura/weekplan" => "landing#markpostura_weekplan", as: :markpostura_weekplan
  get "markpostura/eventi" => "landing#markpostura_events", as: :markpostura_events
  get "markpostura/contenuti" => "landing#markpostura_contents", as: :markpostura_contents
  get "markpostura/contenuti/:slug" => "landing#markpostura_content", as: :markpostura_content
  get "markposturaold" => "landing#markpostura_old", as: :markposturaold
  get "markposturastory" => "landing#markposturastory", as: :markposturastory
  get "posturacorretta/changelog" => "changelog#index",
      defaults: { brand: "posturacorretta", brand_path: "posturacorretta" },
      as: :posturacorretta_changelog
  get "posturacorretta/changelog/aggiornamenti/:slug" => "changelog#show",
      defaults: { brand: "posturacorretta", brand_path: "posturacorretta" },
      as: :posturacorretta_changelog_entry,
      constraints: { slug: /[a-z0-9]+(?:-[a-z0-9]+)*/ }
  get "posturacorretta" => "nodes#domain_home",
      defaults: { path_slug: "posturacorretta" },
      as: :posturacorretta
  get "posturacorretta/espressione" => "nodes#domain_expression",
      defaults: { path_slug: "posturacorretta" },
      as: :posturacorretta_espressione
  get "posturacorretta/consapevolezza" => "nodes#domain_node",
      defaults: { path_slug: "posturacorretta", node_slug: "apprendimento-2-connessione" },
      as: :posturacorretta_consapevolezza
  get "posturacorretta/connessione" => "nodes#domain_node",
      defaults: { path_slug: "posturacorretta", node_slug: "dalla-posturacorretta-al-giardino-del-corpo" },
      as: :posturacorretta_connessione
  get "posturacorretta/partecipa" => "nodes#domain_node",
      defaults: { path_slug: "posturacorretta", node_slug: "partecipa-posturacorretta" },
      as: :posturacorretta_partecipa
  get "posturacorretta/servizi" => "nodes#domain_node",
      defaults: { path_slug: "posturacorretta", node_slug: "servizi-posturacorretta" },
      as: :posturacorretta_servizi
  get "posturacorretta/about" => "nodes#domain_node",
      defaults: { path_slug: "posturacorretta", node_slug: "about-posturacorretta" },
      as: :posturacorretta_about
  get "posturacorretta/faq" => "brands/posturacorretta#faq", as: :posturacorretta_faq
  get "posturacorretta/percorsi/postura-recupero" => "nodes#domain_journey",
      defaults: { path_slug: "posturacorretta" },
      as: :posturacorretta_postura_recupero
  get "posturacorretta/course-data/:node_slug" => "posturacorretta#course_data",
      as: :posturacorretta_course_data,
      constraints: { node_slug: /[a-z0-9]+(?:-[a-z0-9]+)*/ }
  get "posturacorretta/profilo" => "posturacorretta#profile", as: :posturacorretta_profile
  get "posturacorretta/presentazione-posturacorretta" => "posturacorretta#triathlon_handout", as: :posturacorretta_presentation
  get "posturacorretta/guida-triatlon" => redirect("/posturacorretta/presentazione-posturacorretta", status: 301)
  get "posturacorretta/corsi/:corso" => "posturacorretta/learning#course", as: :posturacorretta_course
  post "posturacorretta/corsi/:corso/iscrizione" => "posturacorretta/learning#enroll", as: :posturacorretta_course_enrollment
  get "posturacorretta/corsi/:corso/lezioni" => "posturacorretta/learning#programma", as: :posturacorretta_course_lessons
  get "posturacorretta/corsi/:corso/lezioni/:attivita" => "posturacorretta/learning#programma", as: :posturacorretta_course_lesson
  get "posturacorretta/corsi/:corso/capitoli" => "posturacorretta/learning#percorso_educativo", as: :posturacorretta_course_chapters
  get "posturacorretta/corsi/:corso/capitoli/:capitolo" => "posturacorretta/learning#percorso_educativo", as: :posturacorretta_course_chapter
  post "posturacorretta/corsi/:corso/capitoli/:capitolo/completamento" => "posturacorretta/learning#complete_chapter", as: :posturacorretta_course_chapter_completion
  patch "posturacorretta/contenuti-editoriali/:content_key/pubblicazione" => "posturacorretta/learning#update_publication", as: :posturacorretta_content_publication
  get "posturacorretta/programma" => "posturacorretta/learning#legacy_programma", as: :posturacorretta_programma
  get "posturacorretta/percorso-educativo" => "posturacorretta/learning#legacy_percorso_educativo", as: :posturacorretta_percorso_educativo
  get "posturacorretta/tre-progetti" => "brands/posturacorretta#three_projects", as: :posturacorretta_three_projects
  get "posturacorretta/seme" => "posturacorretta/learning#show", as: :posturacorretta_seme
  get "posturacorretta/seme/percorso" => "posturacorretta/learning#percorso", as: :posturacorretta_seme_percorso
  get "posturacorretta/seme/percorsi-integrati" => redirect("/posturacorretta", status: 301), as: :posturacorretta_seme_integrated_paths
  get "posturacorretta/seme/dashboard/studente" => redirect("/posturacorretta/lezioni", status: 301), as: :posturacorretta_seme_student_dashboard
  get "posturacorretta/lezioni" => "posturacorretta/learning#dashboard_student", as: :posturacorretta_student_dashboard
  get "posturacorretta/lezioni/centri" => redirect("/posturacorretta/centri", status: 301), as: :posturacorretta_lesson_centres
  get "posturacorretta/centri" => "brands/posturacorretta#lesson_centres", as: :posturacorretta_centres
  get "posturacorretta/centri/:slug" => "brands/posturacorretta#centre", as: :posturacorretta_centre
  get "posturacorretta/lezioni/appuntamenti" => "posturacorretta/learning#dashboard_appointments", as: :posturacorretta_student_appointments
  get "posturacorretta/dashboard" => redirect("/posturacorretta/lezioni", status: 301)
  get "posturacorretta/dashboard/appuntamenti" => redirect("/posturacorretta/lezioni/appuntamenti", status: 301)
  get "posturacorretta/area-insegnanti" => "posturacorretta/learning#dashboard_teacher", as: :posturacorretta_teacher_dashboard
  get "posturacorretta/seme/dashboard/insegnante" => redirect("/posturacorretta/area-insegnanti", status: 301), as: :posturacorretta_seme_teacher_dashboard
  get "posturacorretta/primo-mese" => "brands/posturacorretta#primo_mese", as: :posturacorretta_primo_mese
  get "posturacorretta/guida" => "brands/posturacorretta#guide", as: :posturacorretta_guida
  get "posturacorretta/accademia" => "brands/posturacorretta#accademia", as: :posturacorretta_accademia
  get "posturacorretta/accademia/recensioni" => "brands/posturacorretta#accademia_recensioni", as: :posturacorretta_accademia_recensioni
  get "posturacorretta/accademia/:slug" => "brands/posturacorretta#accademia_modulo", as: :posturacorretta_accademia_modulo
  get "posturacorretta/percorso" => redirect("/percorso-integrato", status: 301), as: :posturacorretta_percorso
  get "posturacorretta/percorso/come-funziona" => redirect("/percorso-integrato/docs", status: 301), as: :posturacorretta_percorso_come_funziona
  get "posturacorretta/percorsi-sul-territorio" => "brands/posturacorretta#percorsi_sul_territorio", as: :posturacorretta_percorsi_sul_territorio
  get "posturacorretta/metodiche" => "brands/posturacorretta#metodiche", as: :posturacorretta_metodiche
  get "posturacorretta/metodiche/:slug" => "brands/posturacorretta#metodica", as: :posturacorretta_metodica
  get "posturacorretta/professionisti" => "brands/posturacorretta#professionisti", as: :posturacorretta_professionisti
  get "posturacorretta/professionisti/:slug" => "brands/posturacorretta#professionista", as: :posturacorretta_professionista
  get "posturacorretta/insegnanti" => "brands/posturacorretta#insegnanti", as: :posturacorretta_insegnanti
  get "posturacorretta/insegnanti/:slug" => "brands/posturacorretta#insegnante", as: :posturacorretta_insegnante
  get "posturacorretta/contenuti" => "brands/posturacorretta#contenuti", as: :posturacorretta_contenuti
  get "posturacorretta/corsi" => "brands/posturacorretta#corsi", as: :posturacorretta_corsi
  get "posturacorretta/contenuti/:slug" => "brands/posturacorretta#articolo", as: :posturacorretta_articolo
  get "posturacorretta/eventi" => "brands/posturacorretta#eventi", as: :posturacorretta_eventi
  get "posturacorretta/dash" => "brands/posturacorretta#dash", as: :posturacorretta_dash
  get "posturacorretta/libri" => "brands/posturacorretta#libri", as: :posturacorretta_libri
  get "posturacorretta/visione" => redirect("/posturacorretta/guida?sezione=progetto&capitolo=visione", status: 301), as: :posturacorretta_visione
  get "posturacorretta/libro" => redirect("/posturacorretta/visione", status: 301), as: :posturacorretta_libro
  get "posturacorretta/filosofia" => redirect("/posturacorretta/visione", status: 301), as: :posturacorretta_filosofia
  get "posturacorretta/progetti" => "brands/posturacorretta#progetti", as: :posturacorretta_progetti
  get "posturacorretta/progetti/:slug" => "brands/posturacorretta#progetto", as: :posturacorretta_progetto
  get "posturacorretta/impegno" => "brands/impegno/home#index", defaults: { brand: "posturacorretta" }, as: :posturacorretta_impegno
  resources :data_commitments, controller: "brands/impegno/commitments", only: %i[create update destroy], path: "impegni" do
    collection do
      post :complete_step
    end
    member do
      patch :start
      patch :complete
    end
  end
  get "impegni" => redirect("/impegno?area=user&view=agenda"), as: :legacy_data_commitments
  get "posturacorretta/collabora" => "brands/posturacorretta#collabora", as: :posturacorretta_collabora
  get "posturacorretta/collabora/eventi-sportivi" => "brands/posturacorretta#eventi_sportivi", as: :posturacorretta_eventi_sportivi
  get "posturacorretta/collabora/eventi-sportivi/presentazione.pdf" => "posturacorretta#sport_events_presentation", as: :posturacorretta_eventi_sportivi_pdf
  get "posturacorretta/collabora/professionisti" => "brands/posturacorretta#collabora_professionisti", as: :posturacorretta_collabora_professionisti
  get "posturacorretta/collabora/professionisti/:slug" => "brands/posturacorretta#collabora_professionisti_guida", as: :posturacorretta_collabora_professionisti_guida
  get "posturacorretta/collabora/digital" => "brands/posturacorretta#collabora_digital", as: :posturacorretta_collabora_digital
  get "generaimpresa" => "brands/genera_impresa#index", as: :genera_impresa
  get "generaimpresa/miei-progetti" => "brands/genera_impresa_projects#index", as: :genera_impresa_my_projects
  get "generaimpresa/persone" => "brands/genera_impresa_brand_people#index", as: :genera_impresa_people
  delete "generaimpresa/persone/:id" => "brands/genera_impresa_brand_people#destroy", as: :genera_impresa_person
  post "generaimpresa/persone/:id/reinvia-verifica" => "brands/genera_impresa_brand_people#resend_verification", as: :resend_genera_impresa_person_verification
  post "generaimpresa/miei-progetti" => "brands/genera_impresa_projects#create"
  patch "generaimpresa/miei-progetti/:id" => "brands/genera_impresa_projects#update", as: :genera_impresa_my_project
  get "generaimpresa/miei-progetti/:project_id/persone" => "brands/genera_impresa_people#index", as: :genera_impresa_project_people
  delete "generaimpresa/miei-progetti/:project_id/persone/:id" => "brands/genera_impresa_people#destroy", as: :genera_impresa_project_person
  get "generaimpresa/brand/:slug" => "brands/genera_impresa#brand", as: :genera_impresa_brand
  get "generaimpresa/brand/:slug/materiali/:material" => "brands/genera_impresa#material", as: :genera_impresa_brand_material
  get "generaimpresa/brand/:slug/materiali/:material/esercizi/:position" => "brands/genera_impresa#exercise", as: :genera_impresa_brand_material_exercise
  get "generaimpresa/brand/:slug/materiali/:material/immagini/:position" => "brands/genera_impresa#material_image", as: :genera_impresa_brand_material_image
  get "generaimpresa/progetti/:slug" => "brands/genera_impresa#project", as: :genera_impresa_project
  get "generaimpresa/progetti/:slug/passaggi/:step" => "brands/genera_impresa#project_step", as: :genera_impresa_project_step
  get "brands/svuotamente" => "brands/svuotamente#index", as: :svuotamente
  get "svuotamente" => redirect("/brands/svuotamente", status: 301), as: :legacy_svuotamente
  get "impegno" => "brands/impegno/home#index", as: :impegno
  get "impegno/problemi", to: redirect("/rails4b/problemi", status: 301)
  scope path: "impegno", as: :impegno do
    resources :experiences, path: "esperienze", controller: "brands/impegno/experiences", only: %i[index new create show update]
    resources :experiences, path: "esperienze", controller: "brands/impegno/experiences", only: [] do
      resources :sessions, path: "sessioni", controller: "brands/impegno/experience_sessions", only: %i[create update destroy]
      resources :slots, path: "slot", controller: "brands/impegno/experience_slots", only: %i[create update destroy]
      resources :commitments, path: "impegni", controller: "brands/impegno/experience_commitments", only: %i[create update destroy]
    end
    resources :sessions, path: "sessioni", controller: "brands/impegno/experience_sessions", only: [] do
      resources :slots, path: "slot", controller: "brands/impegno/experience_slots", only: %i[create update destroy]
      resources :commitments, path: "impegni", controller: "brands/impegno/experience_commitments", only: %i[create update destroy]
    end
    resources :slots, path: "slot", controller: "brands/impegno/experience_slots", only: [] do
      resources :commitments, path: "impegni", controller: "brands/impegno/experience_commitments", only: %i[create update destroy]
    end
  end
  get "impegno/composer" => "brands/impegno/composer#show", as: :impegno_composer
  get "impegno/agenda" => "brands/impegno/commitments#index", as: :impegno_agenda
  get "impegno/professionista" => "brands/impegno/professional_workspace#show", as: :impegno_professional
  resources :impegno_contacts, path: "impegno/contacts", controller: "brands/impegno/contacts", as: :impegno_contacts, only: %i[index create edit update destroy]
  resources :impegno_places, path: "impegno/places", controller: "brands/impegno/places", as: :impegno_places, only: %i[index create edit update destroy]

  # Prima sezione della nuova dashboard ufficiale condivisa. Il nome helper è
  # distinto dalle rotte CRUD storiche /impegni durante la migrazione.
  get "data_commitments", to: "workspace/data_commitments#index", as: :workspace_data_commitments
  get "data_commitments/agenda", to: "workspace/data_commitments#agenda", as: :workspace_data_commitments_agenda
  get "data_commitments/week", to: "workspace/data_commitments#week", as: :workspace_data_commitments_week

  # Dashboard utente loggato
  get "dashboard" => "home#dashboard", as: :dashboard
  get "dashboard/viaggiatore" => "pages#viaggiatori", as: :viaggiatori
  patch "dashboard_role" => "home#dashboard_role", as: :dashboard_role
  patch "dashboard_channel" => "home#dashboard_channel", as: :dashboard_channel
  patch "dashboard/brand_accesses/:brand_access_id/current_role" => "brand_access_roles#update", as: :dashboard_brand_access_current_role
  resources :brand_accesses, only: [:create, :destroy]
  resource :profile, only: %i[show update] do
    patch :details
  end
  resources :profile_data_commitment_imports, only: [] do
    member do
      patch :accept
      patch :reject
    end
  end

  namespace :creator_world do
    root "dashboard#show"
    resources :role_assignments, only: [:index, :new, :create, :destroy] do
      resources :nodes, except: [:show] do
        resources :contents, only: [:edit, :update]
        member do
          patch :move
          get :tree
          post :export_yaml
        end
      end
    end
  end

  namespace :teacher do
    root "dashboard#show"
  end

  namespace :tutor do
    root "dashboard#show"
  end

  namespace :professional do
    root "dashboard#show"
  end

  concern :brand_administration do
    get "", to: "dashboard#index", as: :root
    get "dashboard", to: "dashboard#index", as: :dashboard
    resources :nodes, only: %i[index show create update destroy] do
      member do
        patch :lifecycle
        post :processes, action: :create_process
        post :skills, action: :activate_skill
        patch "skills/:activation_id", action: :update_skill, as: :skill
      end
      resources :processes, controller: "node_processes", only: %i[show update] do
        member { post :experiences, action: :create_experience }
      end
      resources :events, only: %i[show update], controller: "node_events", param: :public_id
    end
    get "development", to: "development#index", as: :development
    get "development/:slug", to: "development#show", as: :development_entry,
        constraints: { slug: /[a-z0-9]+(?:-[a-z0-9]+)*/ }
    get "privacy", to: "privacy#index", as: :privacy
    get "requests", to: "brand_requests#index", as: :requests
    delete "requests/:id", to: "brand_requests#destroy", as: :request
    patch "requests/:id/state", to: "brand_requests#update_state", as: :request_state
    post "requests/:id/approve-access", to: "brand_requests#approve_access", as: :request_approve_access
    post "requests/:id/invitation", to: "brand_requests#create_invitation", as: :request_invitation
    get "data-commitments", to: "data_commitments#index", as: :data_commitments
    resources :contents, only: %i[index update]
    get "people", to: "/brands/genera_impresa_brand_people#index", as: :people
    get "projects", to: "/brands/genera_impresa_projects#index", as: :projects
  end

  # Sui domini Brand /admin appartiene al Brand; FlowPulse conserva il controllo globale.
  constraints ->(request) {
    domain = Domain.find_for_host(request.host)
    domain&.resolved_node.present? && domain.resolved_node.slug != "flowpulse"
  } do
    scope "admin", module: "brands/admin", as: :domain_brand_admin do
      concerns :brand_administration
    end
  end

  concern :platform_administration do
    get "", to: "home#dashboard", as: :root
    get "dashboard" => "home#dashboard", as: :dashboard
    post "set_override" => "home#set_override", as: :set_override
    get "elenco_pagine" => "home#elenco_pagine", as: :elenco_pagine
    get "prototipi/*path" => "prototype_pages#show", as: :prototype, format: false
    get "percorso_insegnanti" => "home#percorso_insegnanti", as: :percorso_insegnanti
    get "percorso_insegnanti/fonti/*path" => "didactic_sources#show", as: :didactic_source, format: false
    get "appunti" => "notes#index", as: :notes
    get "appunti/:source/*path" => "notes#show", as: :note
    get "contenuti" => "content_taxonomy#show", as: :content_taxonomy
    get "role_map" => "role_maps#show", as: :role_map
    get "assigned_role_map" => "assigned_role_maps#show", as: :assigned_role_map
    get "assigned_role_map/new" => "assigned_role_maps#new", as: :new_assigned_role_map
    post "assigned_role_map" => "assigned_role_maps#create"
    resources :profiles, only: %i[index show] do
      resources :role_assignments, only: :create, controller: "profile_role_assignments"
      delete "role_assignments/:role_assignment_id", to: "profile_role_assignments#destroy", as: :role_assignment
      resources :brand_accesses, only: %i[index show create destroy], controller: "profile_brand_accesses" do
        member { post :resend_verification }
      end
      resources :nodes, only: %i[index show], controller: "profile_nodes"
      resources :node_responsibilities, only: %i[create destroy], controller: "profile_node_responsibilities"
    end
    resources :domains do
      collection do
        get :export
        post :import
      end
    end
    resources :brands, controller: :brands, only: %i[index show] do
      resources :services, controller: :services, only: %i[create update destroy]
      resources :calendars, controller: :professional_calendars, only: %i[create update destroy]
      resources :processes, controller: :node_processes, only: %i[create update destroy]
    end
    get "brands/:brand_id/materiale/:entry_id", to: "brand_editorial_materials#show", as: :brand_editorial_material
    get "sites/:site_key", to: "editorial_sites#show", as: :editorial_site
    get "sites/:site_key/*path", to: "editorial_sites#show", as: :editorial_site_page, format: false
    get "markpostura/settimane/:week" => "markpostura_weeks#show", as: :markpostura_week
    resources :password_reset_requests, only: :index do
      member do
        patch :complete
      end
    end
    resources :data_commitment_imports, only: %i[index create] do
      collection do
        get :export
        post :queue_export
      end
      member { patch :apply }
    end
    resources :risorse, controller: "/resources", only: [:index, :show]
  end

  namespace :admin do
    concerns :platform_administration
  end

  # Su localhost il prefisso identifica FlowPulse, dato che tutti i Brand
  # condividono lo stesso host. Sui domini dedicati restano canoniche /admin/*.
  scope ":admin_brand_slug/admin", module: "admin", as: :local_domain_admin,
      constraints: { admin_brand_slug: /flowpulse/ } do
    concerns :platform_administration
  end

  # Alias esplicito: la mappa globale di Brand e Node appartiene a FlowPulse.
  get "flowpulse/admin/brands", to: "admin/brands#index", as: :flowpulse_admin_brands
  get "flowpulse/admin/brands/:id", to: "admin/brands#show", as: :flowpulse_admin_brand
  get "flowpulse/admin/production", to: "admin/production_dashboard#index", as: :flowpulse_admin_production
  get "flowpulse/admin/production/nodes/:id", to: "admin/production_dashboard#show", as: :flowpulse_admin_production_node
  post "flowpulse/admin/production/tavolo", to: "admin/production_dashboard#create_inbox", as: :flowpulse_admin_production_inbox_items
  patch "flowpulse/admin/production/tavolo/:id", to: "admin/production_dashboard#update_inbox", as: :flowpulse_admin_production_inbox_item
  delete "flowpulse/admin/production/tavolo/:id", to: "admin/production_dashboard#destroy_inbox"

  scope ":brand_slug/admin", module: "brands/admin", as: :brand_admin,
      constraints: { brand_slug: /[a-z0-9]+(?:-[a-z0-9]+)*/ } do
    concerns :brand_administration
  end

  namespace :sync do
    resources :data_commitment_imports, only: :create
  end

  # Area Demo / Prototipi
  namespace :demo do
    get "mari" => "pages#mari"
    get "viaggiatori" => "pages#viaggiatori"
    get "carta_nautica" => "pages#carta_nautica"

    get "mondi" => "pages#mari"
    get "progetti" => "home#progetti"
    get "lavoro" => "home#lavoro"
    get "salute" => "home#salute"
    get "accademia" => "home#accademia"
    get "pagine/:slug" => "view_pages#show", as: :view_page
  end

  # Libro routes
  get "books/:book_slug" => "libro#index", as: :book
  get "books/:book_slug/gestione/guida" => "libro#guida", as: :book_guida
  get "books/:book_slug/:id" => "libro#show", as: :book_chapter

  get "libro" => "libro#legacy_index", as: :libro
  get "libro/gestione/guida" => "libro#legacy_guida", as: :libro_guida
  get "libro/:id" => "libro#legacy_show", as: :libro_chapter

  get "up" => "rails/health#show", as: :rails_health_check

  # Preview/path locale delle home di dominio. Le route applicative esplicite
  # restano prioritarie perché questo resolver è intenzionalmente in fondo.
  get ":path_slug" => "nodes#domain_home", as: :domain_home_by_slug,
      constraints: { path_slug: /[a-z0-9]+(?:-[a-z0-9]+)*/ }
end
