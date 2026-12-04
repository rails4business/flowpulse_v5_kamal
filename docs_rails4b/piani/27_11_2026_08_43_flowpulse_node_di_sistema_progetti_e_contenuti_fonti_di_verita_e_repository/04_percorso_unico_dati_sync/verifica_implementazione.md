# Verifica dell'implementazione — step 04_percorso_unico_dati_sync

Piano: `27_11_2026_08_43_flowpulse_node_di_sistema_progetti_e_contenuti_fonti_di_verita_e_repository.yml`

Step: **04_percorso_unico_dati_sync — Percorso unico e comando dati:sync**

Data: 3 dicembre 2026

## 1. Obiettivo

Un solo punto che conosce la cartella della fonte di verità locale e un comando che la porta in `config/` e nel
DB locale, senza cambiare cosa legge l'app mentre gira (ponte finché i lettori non passano al DB).

## 2. Modifiche

| File | Cosa |
|---|---|
| `app/services/local_data_source.rb` (nuovo) | cartella in `FLOWPULSE_DATA_DIR`, default `../backup_docs_flowpulse_5/database_content_node_resources/flowpulse`; mappa dei 4 file cartella → `config/`; `sync_to_config!` copia solo i file diversi e salva prima i file sostituiti in `tmp/dati_sync/<data>/` |
| `lib/tasks/dati.rake` (nuovo) | `dati:status` (confronto, nessuna scrittura); `dati:sync` (solo development: copia + import di nodi, domini, linee, mappe, rimozione dei `removed_slugs`, stesso ordine di `deploy:sync_catalogs` senza contenuti e skill) |

Nessuna modifica a lettori, import esistenti, deploy o produzione.

## 3. Prove eseguite (manuali, DB locale)

| Prova | Esito |
|---|---|
| `bin/rails dati:status` | 4 file `uguale` |
| `bin/rails dati:sync` con file uguali | nessuna copia; DB locale: 177 nodi, 30 domini, 1 linea, 1 mappa, 117 posizioni; 0 nodi rimossi |
| Commento di prova aggiunto a `metro_maps.yml` nella cartella | `dati:status` → `DIVERSO`; `dati:sync` → aggiorna `config/metro_maps.yml`, copia precedente in `tmp/dati_sync/20261203-115320/` |
| Ripristino | cartella e `config/` riportati all'originale; `git diff config/metro_maps.yml` vuoto; `dati:status` → 4 file `uguale` |

## 4. Limiti e impedimenti

- Nessun test automatico scritto per `LocalDataSource` e `dati.rake`.
- La cartella non è ancora una repo git (step 10): un errore nella cartella non ha storico.
- I contenuti (`config/data/brands`) non passano ancora da `dati:sync` (step 12).

## 5. Esito

Implementato e provato a mano. Lo stato nel piano resta `implementato`: la conferma spetta all'essere umano.
