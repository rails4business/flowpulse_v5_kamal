# Verifica dell'implementazione — step 06_pulsante_salva_fonte_locale

Piano: `27_11_2026_08_43_flowpulse_node_di_sistema_progetti_e_contenuti_fonti_di_verita_e_repository.yml`

Step: **06_pulsante_salva_fonte_locale — Pulsante "Salva nella fonte locale" nella mappa**

Data: 3 dicembre 2026

## 1. Obiettivo

Nella pagina `/flowpulse/rete/metropolitana/<dominio>`, solo in locale, salvare DB della mappa → `config/` e
cartella della fonte di verità, con la data generale dell'ultimo aggiornamento e un avviso se ci sono modifiche
non salvate.

## 2. Modifiche

| File | Cosa |
|---|---|
| `app/services/local_data_source.rb` | `save_from_database!` (posizioni dal DB in `nodes.yml`, linee e mappe dall'export; un file con gli stessi dati non viene riscritto, così restano commenti e formato; `removed_slugs` delle linee conservati; copie precedenti in `tmp/dati_sync/<data>/`, quelle della cartella con prefisso `cartella_`); data in `.ultimo_allineamento.yml` nella cartella (`at`, `by`: `dati:sync` o `mappa`); `pending_changes?`; `unsynced_folder_files` (protezione) |
| `lib/tasks/dati.rake` | `dati:sync` scrive la data; `dati:status` mostra data e modifiche non salvate |
| `config/routes.rb` | `POST /flowpulse/rete/metropolitana/:hostname/fonte-locale` → `save_local_source` |
| `app/controllers/admin/metro_maps_controller.rb` | azione `save_local_source`; attiva solo con `Rails.env.development?` e cartella presente |
| `app/views/admin/metro_maps/show.html.erb` | pulsante YAML con ⚠ se ci sono modifiche non salvate; nel pannello la sezione "Fonte locale" (data, avviso, pulsante, percorso); i download restano sotto |

**Protezione:** se un file della cartella è diverso da `config/` ed è stato modificato dopo l'ultimo allineamento
(es. modifiche con l'AI), il salvataggio si ferma e chiede `bin/rails dati:sync`.

**Nota:** creare node o ponti e cambiare genitore dalla mappa scriveva già in `config/nodes.yml`
(`NodeCatalogEntryWriter`); il pulsante porta anche queste modifiche nella cartella.

## 3. Prove eseguite (manuali, `bin/rails runner`, DB locale)

| Prova | Esito |
|---|---|
| Confronto senza scrittura | `nodes.yml`, `metro_lines.yml`, `metro_maps.yml`: stessi dati di `config/` |
| Primo salvataggio | nessun file cambiato; data scritta (`2026-12-03T12:09:40`, `mappa`); modifiche non salvate: no |
| Cartella modificata dopo l'allineamento | salvataggio rifiutato: "La cartella ha modifiche non ancora sincronizzate (metro_maps.yml)…"; file ripristinato |
| Stazione `la-prima-settimana-con-posturacorretta` spostata di +10 nel DB | modifiche non salvate: sì; salvataggio → `nodes.yml` aggiornato in `config/` e cartella, copia in `tmp/dati_sync/20261203-120951/` |
| Stazione riportata a x 646 e nuovo salvataggio | `config/nodes.yml` identico all'originale, cartella uguale a `config/`, modifiche non salvate: no |

## 4. Limiti e impedimenti

- La pagina non è stata aperta nel browser (richiede login superadmin): da controllare a vista.
- Nessun test automatico scritto.
- `domains.yml` non viene rigenerato dal DB (la mappa non modifica i domini): viene solo allineato da `config/`.

## 5. Esito

Implementato e provato a mano. Lo stato nel piano resta `da_fare`: la conferma spetta all'essere umano.
