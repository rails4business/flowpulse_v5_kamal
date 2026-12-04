# Inventario di classificazione delle sorgenti locali

Piano: `28_11_2026_08_53_1_flowpulse_e_generaimpresa_struttura_canonica_di_node_content_progetti_e_ammini.yml`

Step: **02_classificazione_sorgenti — Classificare i Node e Content locali esistenti**

Snapshot: 2 dicembre 2026, commit `f37f352`, working tree corrente

Revisione: correzioni richieste da `verifica_implementazione.md` (§6, punti 1–10) e decisione umana
sulla radice dell'albero Node (§7, punto 2).

## 1. Perimetro e regole

Questo inventario classifica le sorgenti senza spostarle o correggerle. I percorsi di destinazione
sono tutti relativi a `config/source_flowpulse/` e saranno usati soltanto negli step successivi.

Regole applicate:

- `flowpulse/nodes.yml` è il futuro catalogo Node completo; gli altri `nodes.yml` sono estratti
  derivati;
- `contents/` contiene Markdown e metadati editoriali; `settings/` contiene configurazioni e
  cataloghi operativi;
- Profile, Professional Brand e affiliazione sono distinti;
- MarkPostura e Radioestesia sono Professional Brand;
- Davide Cattaneo è un Profile condiviso, insegnante PosturaCorretta e professionista Percorso
  Integrato, non un Professional Brand;
- copie, backup, fixture e legacy informale non entrano nelle sorgenti canoniche attive; ogni file
  con `copy`, `backup`, `.bak` o prefisso `old-` nel nome è classificato come tale anche quando si
  trova dentro una cartella attiva;
- `versions/` e `old_chapters_*` sono archivi intenzionali;
- i nomi canonici sono `rails4business`, `percorso-integrato` e `insideadventure`;
- `igieneposturale` è il progetto; `igiene-posturale` è il corso PosturaCorretta;
- **radice dell'albero Node (decisione umana `DR`, 2 dicembre 2026):** la radice corretta è
  `flowpulse`, non `markpostura`. L'albero di destinazione approvato è descritto nel §3.2. Oggi
  `config/nodes.yml` ha ancora `markpostura` come radice: la modifica reale dei `parent_slug` e
  l'import nel database sono rinviati a un piano dedicato, fuori da questo piano e dallo step 03.
  Le destinazioni delle cartelle restano quelle dello step 01: i progetti restano in
  `generaimpresa/projects/<slug>/`.

Codici di decisione usati nelle matrici: `A1`–`A12` rimandano alle decisioni numerate del §5
dell'analisi; `DR` è la decisione sulla radice.

Lo snapshot è stato acquisito da una working tree già modificata dall'utente, incluso
`config/nodes.yml`. L'inventario descrive quindi i file presenti al momento del censimento, non il
solo contenuto di `HEAD`. Nessuna modifica preesistente è stata alterata.

## 2. Riconciliazione del filesystem

### 2.1 Totali per formato

| Formato | File |
|---|---:|
| Markdown `.md` | 551 |
| YAML `.yml`/`.yaml` | 287 |
| Altri: 2 `.bak`, 1 `.DS_Store`, 1 `.gitkeep` | 4 |
| **Totale** | **842** |

I 4 altri file sono `books/il-corpo-un-mondo-da-scoprire/index.yml.bak` (backup),
`books/old-il-corpo-un-mondo-da-scoprire/index.yml.bak` (dentro il legacy `old-*`),
`posturacorretta/.DS_Store` (metadato del filesystem, escluso) e
`markpostura/contenuti/articoli/.gitkeep` (segnaposto tecnico, escluso; classificato nel §2.7).

### 2.2 Copertura per radice

Ogni file appartiene a una sola riga di questa tabella. La somma è 842.

| ID | Sorgente attuale | File | Natura/stato | Unità e destinazione proposta | Lettori | Relazione/decisione |
|---|---|---:|---|---|---|---|
| S01 | `config/data/books/**` | 242 | libri, archivi, legacy e fixture | PosturaCorretta `contents/books/`, con esclusioni in §2.3 | L13, L26, L34, L35 | fallback legacy; classificazione dettagliata sotto |
| S02 | `config/data/brands/**` | 263 | Content, configurazioni, Node snapshot, 4 copie | unità indicate in §2.4 | vedi §2.4 | radice multi-unità; non equivale a Professional Brand |
| S03 | `config/data/contents_published_on.yml` | 1 | registro trasversale attivo | FlowPulse `settings/contents_published_on.yml` | L14, L27 | sorgente unica trasversale |
| S04 | `config/data/discovery/**` | 1 | configurazione attiva | FlowPulse `settings/discovery/` | L15 | sorgente unica |
| S05 | `config/data/flowpulse/**` | 4 | cataloghi trasversali attivi | FlowPulse `settings/` | L05, L16 | sorgente unica; dettaglio in §2.7 |
| S06 | `config/data/generaimpresa/**` | 3 | registri attivi con incoerenze dichiarate | GeneraImpresa `settings/` | L17 | Davide e `igiene-posturale` da correggere in seguito; dettaglio in §2.7 |
| S07 | `config/data/markpostura/**` | 12 | Content e pianificazione attivi, 1 segnaposto | Professional Brand `generaimpresa/professional_brands/markpostura/{contents,settings}/` | L05, L18 | sovrapposto a S02/MarkPostura e S14; dettaglio in §2.7 |
| S08 | `config/data/people/**` | 1 | metadati pubblici condivisi | FlowPulse `profiles/index.yml` | L19 | eccezione canonica; nessun dato di accesso |
| S09 | `config/data/percorso_integrato/**` | 2 | configurazioni attive | progetto `generaimpresa/projects/percorso-integrato/settings/` | L20, L32 | sovrapposto a S02/Percorso Integrato; dettaglio in §2.7 |
| S10 | `config/data/performance/**` | 1 | configurazione attiva | FlowPulse `settings/performance/` | L21 | sorgente unica |
| S11 | `config/data/posturacorretta/**` | 271 | Content, cataloghi, configurazioni, 3 copie, 1 backup | progetto `generaimpresa/projects/posturacorretta/{contents,settings}/`, con esclusioni in §2.5 | L07–L12, L18, L22, L28, L31–L34 | sovrapposto a S02/PosturaCorretta |
| S12 | `config/data/radioestesia/**` | 6 | Content e configurazione attivi | Professional Brand `generaimpresa/professional_brands/radioestesia/{contents,settings}/` | L23, L31 | sovrapposto a S02/Radioestesia; dettaglio in §2.7 |
| S13 | `config/data/rails4b/**` | 26 | Content e configurazioni attivi | Rails4Business `{contents,settings}/` | L05, L24, L27, L31 | nome radice legacy; sovrapposto a S02/Rails4Business; dettaglio in §2.7 |
| S14 | `config/data/sites/**` | 9 | configurazioni sito e documentazione | FlowPulse `settings/sites/` per il generico; unità proprietarie per i siti | L18, L25 | dettaglio in §2.6 |
|  | **Totale** | **842** |  |  |  |  |

Riepilogo dei file fuori dalle sorgenti attive (dettaglio nel §5):

| Stato | File | Righe |
|---|---:|---|
| copia | 16 | `chapters copy/` (9), copie in `brands/posturacorretta/courses/` (4), copie in `posturacorretta/guide/` (2), `taxonomies copy.yml` (1) |
| backup | 2 | `il-corpo-un-mondo-da-scoprire/index.yml.bak`, `home/home_old_backup.yml` |
| legacy informale | 82 | `books/old-il-corpo-un-mondo-da-scoprire/**` |
| fixture | 5 | `books/test-hidden-book/**` |
| metadato o segnaposto | 2 | `posturacorretta/.DS_Store`, `markpostura/contenuti/articoli/.gitkeep` |
| **Totale esclusi** | **107** |  |
| archivio intenzionale (separato dagli attivi) | 80 | `old_chapters_20260715/` (79), `versions/` (1) |

Restano quindi 655 file attivi o concorrenti (842 − 107 − 80).

### 2.3 Dettaglio `books/`

| Sorgente | File | Stato | Destinazione proposta | Lettori | Decisione | Note |
|---|---:|---|---|---|---|---|
| `books/il-corpo-un-mondo-da-scoprire/{book.yml,index.yml,chapters/**}` | 65 | attivo legacy | PosturaCorretta `contents/books/il-corpo-un-mondo-da-scoprire/` | L13, L26, L34 | `A8` | MarkPostura autore; letto tramite fallback legacy |
| `books/il-corpo-un-mondo-da-scoprire/chapters copy/**` | 9 | copia | escluso dalle sorgenti attive | nessun lettore individuato | `A8`, `A12` | 6 file identici byte-per-byte a capitoli di `chapters/` |
| `books/il-corpo-un-mondo-da-scoprire/index.yml.bak` | 1 | backup | escluso dalle sorgenti attive | nessun lettore individuato | `A12` | versione divergente di `index.yml` |
| `books/il-corpo-un-mondo-da-scoprire/old_chapters_20260715/**` | 79 | archivio intenzionale | archivio del libro, separato dagli attivi | nessun lettore individuato | `A8`, `A12` | 78 file identici a file di `old-il-corpo-un-mondo-da-scoprire/` |
| `books/il-corpo-un-mondo-da-scoprire/versions/**` | 1 | archivio intenzionale | archivio del libro, separato dagli attivi | nessun lettore individuato | `A8`, `A12` | — |
| `books/old-il-corpo-un-mondo-da-scoprire/**` | 82 | legacy informale | escluso dagli attivi; resta recuperabile dalla sorgente precedente | nessun lettore individuato | `A12` | include un `index.yml.bak` |
| `books/test-hidden-book/**` | 5 | fixture | escluso dagli attivi; da collocare con le fixture nello step pertinente | L35 (`libro_controller_test.rb`) | `A8`, `A12` | — |
| **Totale** | **242** |  |  |  |  |  |

Il controllo SHA-256 rileva **84 gruppi duplicati**, tutti composti da due file e tutti dentro
`config/data/books/` (168 file coinvolti): 6 gruppi collegano `chapters/` e `chapters copy/`, 78
collegano `old_chapters_20260715/` e `old-il-corpo-un-mondo-da-scoprire/`. Sono duplicati
byte-per-byte, distinti dalle sovrapposizioni semantiche elencate nel §5. Le 10 copie fuori da
`books/` (§2.4, §2.5) non hanno gemelli identici.

### 2.4 Dettaglio `brands/`

| Sorgente | File | Tipo prevalente | Unità/destinazione proposta | Lettori | Relazione | Decisione | Note |
|---|---:|---|---|---|---|---|---|
| `brands/CHANGELOG.md` | 1 | Content trasversale | FlowPulse `contents/changelog/` | nessun lettore individuato | sorgente unica | `contents/`/`settings/` | file alla radice, ownership tecnica |
| `brands/flowpulse/**` | 14 | changelog/development | FlowPulse `contents/` | L06 | sorgente unica | `contents/`/`settings/` | cartella vuota `development/entries/posturacorretta/` |
| `brands/rails4business/**` | 17 | changelog, Content, corso | Rails4Business `contents/` | L05, L06, L27 | sovrapposto a S13 | `A10` | i `content.yml` puntano a Markdown sotto `rails4b/` |
| `brands/impegno/**` | 6 | changelog | Impegno `contents/` | L06 | sorgente unica | `contents/`/`settings/` | — |
| `brands/generaimpresa/**` | 5 | changelog e corso | GeneraImpresa `contents/` | L05, L06, L27 | riferimenti a Markdown sotto `rails4b/` | `contents/`/`settings/` | il corso `ho-un-progetto` usa capitoli in `rails4b/contenuti/` |
| `brands/markpostura/**` | 11 | changelog e Content | Professional Brand MarkPostura `contents/` | L05, L06, L27 | sovrapposto a S07 e S14 | `A3` | i `content.yml` puntano a Markdown sotto `markpostura/` |
| `brands/posturacorretta/**`, escluse le 4 copie | 135 | libri, corsi, Content, sviluppo, editoriale, Node | progetto PosturaCorretta `{contents,settings,nodes.yml}` | L03, L04, L05, L06, L07, L12, L13, L27, L31, L32 | sovrapposto a S11; include snapshot divergente | `A6`, `A7`, `A8` | `books/postura-corretta-in-un-mese/**` (13 file) separato nel sottogruppo libri |
| `brands/posturacorretta/courses/inizia-con-posturacorretta/chapters/* copy*.md` | 4 | copie | escluso dalle sorgenti attive | nessun lettore individuato (non referenziate da `course.yml`) | versioni divergenti degli originali | `A12` | `benefici-postura-corretta copy.md`, `copy 2.md`, `copy 3.md`, `incontro-salute-metodiche copy.md` |
| `brands/percorso-integrato/**` | 33 | documenti, changelog, editoriale, esempio | progetto Percorso Integrato `{contents,settings}/` | L01, L04, L06, L20, L32 | sovrapposto a S09 e dati S11 | `A5`, `A10` | `docs/02_persone/` letto anche da PosturaCorretta |
| `brands/cantachetipassa/**` | 19 | accordion, changelog, sviluppo, Node | progetto Cantachetipassa `{contents,settings,nodes.yml}` | L03, L06, L31 | snapshot divergente | `A7` | — |
| `brands/corpoecoscienza/**` | 8 | pagine, professionisti, sito, Node | progetto Corpo e Coscienza `{contents,settings,nodes.yml}` | L03, L29 | snapshot divergente | `A7` | snapshot con `position: 1` contro decisione 3 |
| `brands/radioestesia/**` | 3 | changelog | Professional Brand Radioestesia `contents/` | L06, L23 | sovrapposto a S12 | `A4` | — |
| `brands/svuotamente/**` | 2 | changelog | progetto Svuotamente `contents/` | L06 | sorgente unica | `contents/`/`settings/` | — |
| `brands/igieneposturale/**` | 2 | changelog | progetto Igieneposturale `contents/` | L06 | distinto dal corso `igiene-posturale` | `A11` | — |
| `brands/ilgiardinodelcorpo/**` | 3 | changelog | progetto Il Giardino del Corpo `contents/` | L06 | sorgente unica | `contents/`/`settings/` | — |
| **Totale** | **263** |  |  |  |  |  |  |

Sottogruppi non omogenei da mantenere distinti nello spostamento futuro:

- `nodes.yml` → estratti derivati, mai fonte primaria;
- `changelog/`, `contents/`, `books/`, `courses/`, `pages/`, `accordion/`, `docs/` → `contents/`;
- `development/`, `editorial.yml`, `site.yml`, `professionals/` e cataloghi operativi →
  `settings/`, salvo file Markdown editoriali interni da conservare in `contents/`;
- `brands/posturacorretta/books/postura-corretta-in-un-mese/**` (13 file) → PosturaCorretta
  `contents/books/postura-corretta-in-un-mese/`, MarkPostura autore.

Le cartelle vuote `brands/posturacorretta/brain_experiences/` e `process_chains/` non contengono
file e non incidono sui conteggi.

### 2.5 Dettaglio `posturacorretta/`

| Sorgente | File | Stato/tipo | Destinazione proposta o esclusione | Lettori | Decisione | Note |
|---|---:|---|---|---|---|---|
| `.DS_Store` | 1 | metadato filesystem | escluso | nessun lettore | regola copie/backup | non migrare |
| `accademia/**` | 185 | didattica, Content e configurazioni attivi | PosturaCorretta `{contents,settings}/accademia/` | L08, L12, L22, L32, L33 | `contents/`/`settings/`, `A5` | `teachers/` referenzia il Profile condiviso |
| `collegamenti/**` | 2 | configurazioni attive | PosturaCorretta `settings/collegamenti/` | L12, L32 | `contents/`/`settings/` | letto anche da Percorso Integrato |
| `contenuti/**` | 6 | Content e cataloghi attivi | PosturaCorretta `{contents,settings}/` | L05, L10, L12, L22, L28 | `contents/`/`settings/` | `catalog.yml` scritto da `youtube.rake` |
| `eventi/**` | 1 | catalogo attivo | PosturaCorretta `settings/eventi/` | L05, L12 | `contents/`/`settings/` | — |
| `guide/**`, escluse le 2 copie | 14 | guide Markdown e indici YAML | PosturaCorretta `{contents,settings}/guide/` | L12, L22, L32 | `contents/`/`settings/` | — |
| `guide/01_primo_mese/00_ultima_sconfitta copy.md`, `01_errori copy.md` | 2 | copie | escluso dagli attivi | nessun lettore individuato (non referenziate da `indice.yml`) | `A12` | l'originale senza `copy` non è presente |
| `home/home.yml`, `home/README.md` | 2 | configurazione e documentazione attive | PosturaCorretta `{settings,contents}/home/` | L31 | `contents/`/`settings/` | — |
| `home/home_old_backup.yml` | 1 | backup informale | escluso dagli attivi | nessun lettore individuato | `A12` | versione divergente di `home.yml` |
| `libri_pubblicati/**` | 1 | catalogo attivo | PosturaCorretta `settings/books/` | L12 | `A8` | — |
| `listino.yml` | 1 | configurazione attiva | PosturaCorretta `settings/listino.yml` | L11 | `contents/`/`settings/` | — |
| `metodiche/**` | 12 | Content e cataloghi attivi | PosturaCorretta `{contents,settings}/metodiche/` | L08, L09, L12 | `contents/`/`settings/` | — |
| `percorso/**` | 1 | configurazione attiva | PosturaCorretta `settings/percorso/` | L32, L34 | `contents/`/`settings/` | — |
| `posturacorretta_professionisti.yml` | 1 | registro editoriale attivo | PosturaCorretta `settings/professionals.yml` | L12, L32 | `A1`, `A5` | usa `profile_slug` |
| `professionisti/**` | 1 | registro attivo | PosturaCorretta `settings/professionals/` | nessun lettore individuato | `A1` | verificare nello step 05 |
| `progetti/**` | 35 | Content e cataloghi attivi | PosturaCorretta `{contents,settings}/projects/` | L11, L12 | `contents/`/`settings/` | i file `test-*.md` sono schede di sperimentazioni, non fixture |
| `programmi/**` | 2 | configurazioni attive | PosturaCorretta `settings/programs/` | L07, L12, L18, L22 | `contents/`/`settings/` | letto anche da MarkPostura |
| `shared/**` | 1 | configurazione condivisa | PosturaCorretta `settings/shared/` | L31 | `contents/`/`settings/` | — |
| `taxonomies.yml` | 1 | configurazione attiva | PosturaCorretta `settings/taxonomies.yml` | L10, L32 | `contents/`/`settings/` | — |
| `taxonomies copy.yml` | 1 | copia informale | escluso dagli attivi | nessun lettore individuato | `A12` | — |
| **Totale** | **271** |  |  |  |  |  |

I profili insegnante sotto `accademia/teachers/` restano contenuti/relazioni di PosturaCorretta e
referenziano il Profile condiviso. Antonio Ventura e Davide Cattaneo sono insegnanti
PosturaCorretta; Davide mantiene inoltre la pagina professionale principale in Percorso
Integrato.

### 2.6 Dettaglio siti e configurazioni trasversali

| Sorgente | File | Destinazione proposta | Lettori | Decisione | Note |
|---|---:|---|---|---|---|
| `sites/README.md` | 1 | FlowPulse `settings/sites/README.md` | nessun lettore Ruby (documentazione) | `A9` | documentazione tecnica trasversale |
| `sites/markpostura_it/**` | 6 | Professional Brand MarkPostura `settings/sites/markpostura_it/` | L18, L25 | `A9` | segue `site.node_slug` |
| `sites/posturacorretta_it/**` | 2 | progetto PosturaCorretta `settings/sites/posturacorretta_it/` | L25 | `A9` | segue `site.node_slug` |
| `discovery/domains.yml` | 1 | FlowPulse `settings/discovery/domains.yml` | L15 | `A9` | trasversale |
| `performance/domain_budgets.yml` | 1 | FlowPulse `settings/performance/domain_budgets.yml` | L21 | `A9` | trasversale |
| `contents_published_on.yml` | 1 | FlowPulse `settings/contents_published_on.yml` | L14, L27 | — | trasversale; scritto da `contents.rake` |
| `people/profiles.yml` | 1 | FlowPulse `profiles/index.yml` | L19 | `A1`, `A2` | solo metadati pubblici |

### 2.7 Dettaglio delle altre radici

| Sorgente | File | Stato | Destinazione proposta | Lettori | Decisione | Note |
|---|---:|---|---|---|---|---|
| `markpostura/contenuti/articoli/2026/*.md` | 8 | attivo | MarkPostura `contents/articoli/2026/` | L05, L27 | `A3` | corpo dei Content di `brands/markpostura/contents/` |
| `markpostura/contenuti/articoli/.gitkeep` | 1 | escluso | escluso: segnaposto tecnico senza contenuto | nessun lettore | regola copie/backup | la cartella contiene già file |
| `markpostura/contenuti/catalog.yml` | 1 | attivo | MarkPostura `settings/catalog.yml` | nessun lettore attivo: L05 lo esclude | `A3` | duplicazione semantica con `brands/markpostura/contents/` |
| `markpostura/settimane/**` | 1 | attivo | MarkPostura `settings/settimane/` | L18 | `A3` | — |
| `markpostura/timeline.md` | 1 | attivo | MarkPostura `contents/timeline.md` | nessun lettore individuato | `A3` | verificare nello step 05 |
| `rails4b/contenuti/**/*.md` | 21 | attivo | Rails4Business `contents/` | L05, L27, L31 | `A10` | 5 capitoli sono usati dal corso GeneraImpresa `ho-un-progetto` |
| `rails4b/contenuti/catalog.yml` | 1 | attivo | Rails4Business `settings/catalog.yml` | nessun lettore attivo: L05 lo esclude | `A10` | duplicazione semantica con `brands/rails4business/contents/` |
| `rails4b/{idee,landing,percorso}.yml` | 3 | attivo | Rails4Business `settings/` | L31 | `A10` | — |
| `rails4b/skills.yml` | 1 | attivo | Rails4Business `settings/skills.yml` | L24 | `A10` | contiene `source_path` |
| `flowpulse/contenuti/catalog.yml` | 1 | attivo | FlowPulse `settings/contenuti/catalog.yml` | L05 | `contents/`/`settings/` | — |
| `flowpulse/esperienze/catalog.yml` | 1 | attivo | FlowPulse `settings/esperienze/catalog.yml` | nessun lettore individuato | `contents/`/`settings/` | verificare nello step 05 |
| `flowpulse/gerarchia.yml` | 1 | attivo | FlowPulse `settings/gerarchia.yml` | nessun lettore individuato | `contents/`/`settings/` | verificare nello step 05 |
| `flowpulse/projects.yml` | 1 | attivo | FlowPulse `settings/projects.yml` | L16 | `contents/`/`settings/` | — |
| `generaimpresa/brands.yml` | 1 | attivo con incoerenze | GeneraImpresa `settings/brands.yml` | L17 | `A5`, `A11` | voce `davide-cattaneo` e uso di `igiene-posturale` da correggere in seguito |
| `generaimpresa/brands_in_costruzione.yml` | 1 | attivo | GeneraImpresa `settings/brands_in_costruzione.yml` | L17 | `A4` | — |
| `generaimpresa/projects.yml` | 1 | attivo | GeneraImpresa `settings/projects.yml` | L17 | `contents/`/`settings/` | — |
| `radioestesia/contenuti/*.md` | 5 | attivo | Radioestesia `contents/` | L23 | `A4` | letti tramite `source` di `site.yml` |
| `radioestesia/site.yml` | 1 | attivo | Radioestesia `settings/site.yml` | L23, L31 | `A4` | — |
| `percorso_integrato/site.yml` | 1 | attivo | Percorso Integrato `settings/site.yml` | L20 | `A10` | — |
| `percorso_integrato/comuni.yml` | 1 | attivo | Percorso Integrato `settings/comuni.yml` | L32 | `A10` | — |
| **Totale** | **53** |  |  |  |  |  |

Le destinazioni abbreviate valgono sotto `generaimpresa/professional_brands/<slug>/` per MarkPostura
e Radioestesia e sotto `generaimpresa/projects/percorso-integrato/` per Percorso Integrato. Il
totale riconcilia S05, S06, S07, S09, S12 e S13 (4 + 3 + 12 + 2 + 6 + 26).

## 3. Catalogo Node e snapshot

### 3.1 Integrità

| Controllo | Esito |
|---|---|
| ambienti YAML | `default`, `development`, `test`, `production`; alias condivisi |
| Node attivi | 177 |
| slug Node univoci | 177 |
| tipi | 2 `professional`, 175 `project` |
| parent mancanti | 0 |
| `removed_slugs` | 27, separati dagli attivi |
| radice attuale in `config/nodes.yml` | `markpostura` |
| radice di destinazione (`DR`) | `flowpulse`; modifica rinviata a un piano dedicato |
| snapshot Node sotto `brands/` | 3 file, 4 record complessivi |

### 3.2 Riepilogo per ramo

Albero di destinazione approvato (`DR`):

```text
flowpulse (radice)
├── rails4business
├── impegno
└── generaimpresa
    ├── markpostura (professional)
    │   ├── risorse-markpostura
    │   ├── posturacorretta
    │   ├── percorso-integrato
    │   ├── igieneposturale
    │   ├── ilgiardinodelcorpo
    │   ├── corpoecoscienza
    │   └── cantachetipassa
    ├── ho-un-progetto
    ├── insideadventure
    ├── svuotamente
    └── brand-in-costruzione
        └── radioestesia
```

Cambiano 5 `parent_slug`: `flowpulse` diventa radice; `rails4business`, `impegno` e
`generaimpresa` passano sotto `flowpulse`; `markpostura` passa sotto `generaimpresa`. Tutti gli
altri `parent_slug` restano invariati. Le cartelle di destinazione non cambiano: i sei progetti
figli di `markpostura` restano in `generaimpresa/projects/<slug>/`.

| Ramo | Parent attuale | Parent di destinazione | Node | Unità canonica | Destinazione estratto |
|---|---|---|---:|---|---|
| `flowpulse` | `markpostura` | — (radice) | 1 | FlowPulse | `flowpulse/nodes.yml`, radice del catalogo completo |
| `rails4business` | `markpostura` | `flowpulse` | 4 | Rails4Business | `rails4business/nodes.yml` |
| `impegno` | `markpostura` | `flowpulse` | 1 | Impegno | `impegno/nodes.yml` |
| `generaimpresa`, `ho-un-progetto`, `brand-in-costruzione` | `markpostura` / `generaimpresa` | `flowpulse` / invariato | 3 | GeneraImpresa | `generaimpresa/nodes.yml` |
| `insideadventure` | `generaimpresa` | invariato | 1 | progetto InsideAdventure | `generaimpresa/projects/insideadventure/nodes.yml` |
| `svuotamente` | `generaimpresa` | invariato | 1 | progetto Svuotamente | `generaimpresa/projects/svuotamente/nodes.yml` |
| `radioestesia` | `brand-in-costruzione` | invariato | 1 | Professional Brand Radioestesia | `generaimpresa/professional_brands/radioestesia/nodes.yml` |
| `markpostura`, `risorse-markpostura` | — (radice attuale) / `markpostura` | `generaimpresa` / invariato | 3 | Professional Brand MarkPostura | `generaimpresa/professional_brands/markpostura/nodes.yml` |
| `posturacorretta` | `markpostura` | invariato | 132 | progetto PosturaCorretta | `generaimpresa/projects/posturacorretta/nodes.yml` |
| `percorso-integrato` | `markpostura` | invariato | 25 | progetto Percorso Integrato | `generaimpresa/projects/percorso-integrato/nodes.yml` |
| `igieneposturale` | `markpostura` | invariato | 2 | progetto Igieneposturale | `generaimpresa/projects/igieneposturale/nodes.yml` |
| `ilgiardinodelcorpo` | `markpostura` | invariato | 1 | progetto Il Giardino del Corpo | `generaimpresa/projects/ilgiardinodelcorpo/nodes.yml` |
| `corpoecoscienza` | `markpostura` | invariato | 1 | progetto Corpo e Coscienza | `generaimpresa/projects/corpoecoscienza/nodes.yml` |
| `cantachetipassa` | `markpostura` | invariato | 1 | progetto Cantachetipassa | `generaimpresa/projects/cantachetipassa/nodes.yml` |
| **Totale** |  |  | **177** |  |  |

Rispetto alla versione precedente: il Node `markpostura` passa dal solo catalogo completo
all'estratto del Professional Brand MarkPostura (`MP`, ora 3 Node) e `flowpulse` è la radice del
catalogo completo. Il catalogo completo `flowpulse/nodes.yml` contiene comunque tutti i 177 Node.

### 3.3 Confronto degli snapshot esistenti

| Snapshot | Record | Solo catalogo generale | Solo snapshot | Decisione |
|---|---|---|---|---|
| `brands/cantachetipassa/nodes.yml` | `cantachetipassa` | `lane_container`, `professional_owner_slug` | `description`, `position`, `view_type` | unire nel futuro catalogo; posizione confermata 1 (oggi 1) |
| `brands/corpoecoscienza/nodes.yml` | `corpoecoscienza` | `lane_container`, `professional_owner_slug` | `description`, `position`, `view_type` | unire nel futuro catalogo; posizione confermata 3 (oggi 1) |
| `brands/posturacorretta/nodes.yml` | `posturacorretta` | `lane_container`, `map_color`, `map_placements`, `navigation`, `operator_roles`, `professional_owner_slug` | `position`, `view_type` | unire nel futuro catalogo; posizione confermata 7 (oggi 2) |
| `brands/posturacorretta/nodes.yml` | `prova` | record assente | intero record | residuo accidentale: escluso, non eliminato ora |

I campi presenti in entrambe le parti hanno valori identici. Due snapshot hanno oggi una posizione
diversa da quella confermata: PosturaCorretta ha `position: 2` contro 7 e Corpo e Coscienza ha
`position: 1` contro 3. Le decisioni confermate usano le posizioni verificate nello stato
applicativo durante l'analisi. I tre snapshot dichiarano `parent_slug: markpostura`, coerente con
l'albero di destinazione. `view_type: default` può essere omesso. La descrizione canonica da
conservare per PosturaCorretta è:

> Non è solo stare ben dritti con la schiena. Salute perfetta con PosturaCorretta. Con le metodiche
> posturali impara a conoscere come funziona il tuo corpo e come riattivare la tua fisiologia.

## 4. Lettori e scrittori

| ID | File/componente | Modalità e sorgenti | Tipo | Test esistente | Impatto previsto nello step 05 |
|---|---|---|---|---|---|
| L01 | `NodeCatalog`, `MetroCatalogExporter`, `MetroMapCatalog`, `PublicNodePresentation` | `config/nodes.yml`, letterale/default; `PublicNodePresentation` legge anche `brands/percorso-integrato/docs/02_persone` | lettura/esportazione | `test/services/node_catalog_test.rb`, `test/services/metro_map_catalog_test.rb`, `test/controllers/admin/metro_maps_controller_test.rb`; `PublicNodePresentation`: nessun test individuato | centralizzare il nuovo catalogo completo |
| L02 | `NodeCatalogEntryWriter`, `lib/tasks/nodes.rake` | `config/nodes.yml` | scrittura/import/sync | `test/services/node_catalog_entry_writer_test.rb`; `nodes.rake`: nessun test individuato | aggiornare solo dopo la migrazione; non eseguiti qui |
| L03 | `BrandNodeSnapshot` | `brands/<brand>/nodes.yml`, interpolato | lettura | `test/services/brand_node_snapshot_test.rb` | puntare agli estratti derivati |
| L04 | `BrandEditorial::Repository` | `brands/**` e `source` sotto `config/data`, dinamico | lettura | `test/services/brand_editorial/repository_test.rb` | nuovo resolver e controllo dei riferimenti relativi |
| L05 | `ContentCatalog`, `DomainContentCatalog`, `DomainEventCatalog` | root `config/data`, glob (`brands/*/courses/*/course.yml`, `brands/*/contents/*/content.yml`, `*/contenuti/catalog.yml` esclusi MarkPostura e Rails4B, `*/eventi/eventi.yml`) e `content_path` | lettura | `test/services/content_catalog_test.rb`, `test/services/domain_content_catalog_test.rb`; `DomainEventCatalog`: nessun test individuato | sostituire la root e preservare la ricerca multi-unità |
| L06 | `ChangelogRepository`, `FlowpulseDevelopmentRepository` | `brands/*/{changelog,development}` | lettura | `test/services/changelog_repository_test.rb`, `test/controllers/changelog_controller_test.rb`, `test/services/flowpulse_development_repository_test.rb` | risolvere per unità canonica |
| L07 | `Posturacorretta::ContentRepository`, `HomeCourseCatalog` | `brands/posturacorretta/courses` e root PosturaCorretta | lettura | `test/services/posturacorretta/content_repository_test.rb`, `test/services/posturacorretta/home_journey_test.rb` | consolidare le due radici PosturaCorretta |
| L08 | `AcademyCurriculum` | `posturacorretta/accademia`, metodiche | lettura | nessun test individuato | aggiornare Content e settings separatamente |
| L09 | `PosturacorrettaMethodologies`, helper metodiche | `posturacorretta/metodiche` | lettura | nessun test individuato | aggiornare radice del progetto |
| L10 | `PosturacorrettaTaxonomies`, controller tassonomie | tassonomie PosturaCorretta | lettura | nessun test individuato | escludere `taxonomies copy.yml` |
| L11 | `Posturacorretta::Listino`, `PosturacorrettaProjectCatalog` | listino e progetti | lettura | `test/services/posturacorretta/listino_test.rb`; `PosturacorrettaProjectCatalog`: nessun test individuato | aggiornare settings del progetto |
| L12 | controller/helper/viste PosturaCorretta | molti literal e root dinamiche | lettura | `test/controllers/posturacorretta_controller_test.rb`, `test/controllers/posturacorretta_contents_controller_test.rb` | intervento distribuito; non basta un resolver unico |
| L13 | `BrandEditorial::BookLocator`, `LibroController`, task libri | brand books con fallback `books/` | lettura/strumenti | `test/services/brand_editorial/book_locator_test.rb`, `test/controllers/libro_controller_test.rb`, `test/controllers/posturacorretta_books_controller_test.rb` | rimuovere il fallback solo dopo la migrazione |
| L14 | `ContentPublishedOn`, `contents.rake` | registro trasversale | lettura/scrittura | `test/services/content_published_on_test.rb` | puntare a FlowPulse settings |
| L15 | `PublicDiscovery::DomainCatalog` | `discovery/domains.yml` | lettura | `test/services/public_discovery/domain_catalog_test.rb` | puntare a FlowPulse settings |
| L16 | `FlowpulseProjectRegistry` | `flowpulse/projects.yml` | lettura | `test/models/flowpulse_project_registry_test.rb` | puntare a FlowPulse settings; mantenere distinti progetti e Professional Brand |
| L17 | `GeneraImpresaCatalog`, admin brands | registri GeneraImpresa | lettura | `test/controllers/domains_controller_test.rb`, `test/controllers/admin/brands_controller_test.rb` | conservare registri e distinzione progetti/Professional Brand; correggere incoerenze in step dedicato |
| L18 | `MarkposturaWeekPlan` | siti MarkPostura, settimane, calendario PosturaCorretta | lettura incrociata | `test/services/markpostura_week_plan_test.rb`, `test/controllers/admin/markpostura_weeks_controller_test.rb` | risolvere due unità senza duplicare dati |
| L19 | `PersonProfileCatalog` | `people/profiles.yml` | lettura | nessun test individuato | puntare a `flowpulse/profiles/index.yml` |
| L20 | `PercorsoIntegratoCatalog` e relativo controller | `percorso_integrato/**`, docs brand e dati PosturaCorretta | lettura | `test/controllers/brands/percorso_integrato_controller_test.rb`; `test/services/percorso_integrato/sheet_agenda_test.rb` (non tracciato, lavoro in corso) | consolidare il progetto e mantenere riferimenti Profile |
| L21 | `Performance::DomainBudgetCatalog` | `performance/domain_budgets.yml` | lettura | `test/services/performance/domain_budget_catalog_test.rb` | puntare a FlowPulse settings |
| L22 | `Posturacorretta::LearningController`, didactic sources, prototype pages | molte path didattiche e `source_path` | lettura dinamica | `test/controllers/posturacorretta/learning_controller_test.rb`, `test/controllers/admin/prototype_pages_controller_test.rb`; didactic sources: nessun test individuato | aggiornamento coordinato di cataloghi e riferimenti relativi |
| L23 | landing/changelog Radioestesia | `radioestesia/site.yml` e Content dinamici | lettura | `test/controllers/radioestesia_controller_test.rb`, `test/controllers/changelog_controller_test.rb` | puntare al Professional Brand |
| L24 | `ReusableSkillSnapshot`, `SkillProductSnapshot`, `SkillProduct` | `rails4b/**`, `source_path` sotto `config/data` | lettura/validazione | `test/services/reusable_skill_snapshot_test.rb`, `test/services/skill_product_snapshot_test.rb`, `test/models/skill_product_test.rb`, `test/controllers/brands/rails4business/reusable_skills_controller_test.rb` | nome canonico `rails4business`; rivedere validatore path |
| L25 | `Editorial::SiteRepository`, `Pwa::SiteConfig`, `DomainArchitectureAudit` | `sites/*`, glob | lettura | `test/services/editorial/site_repository_test.rb`, `test/services/domain_architecture_audit_test.rb`, `test/controllers/admin/editorial_sites_controller_test.rb`; `Pwa::SiteConfig`: nessun test individuato | resolver per owner indicato da `site.node_slug` |
| L26 | `lib/tasks/book.rake`, `book_index_import.rake` | root legacy e vecchie path `book_index.yml`/`book` | lettura/scrittura | nessun test individuato | separare comandi attivi da task obsoleti |
| L27 | `lib/tasks/contents.rake` | `brands/**`, registro pubblicazioni | validazione/import/scrittura | nessun test del task; `ContentCatalog` coperto da `test/services/content_catalog_test.rb` | aggiornare dopo lo spostamento; non eseguito qui |
| L28 | `lib/tasks/youtube.rake` | catalogo Content PosturaCorretta | lettura/scrittura | nessun test individuato | puntare al progetto; non eseguito qui |
| L29 | `CorpoECoscienzaCatalog` | `brands/corpoecoscienza` | lettura | `test/controllers/brands/corpo_e_coscienza_controller_test.rb` | puntare al progetto canonico |
| L31 | `LandingController`, `DomainsController` | literal per Rails4Business, Radioestesia, PosturaCorretta e Cantachetipassa | lettura | `test/controllers/landing_controller_test.rb`, `test/controllers/domains_controller_test.rb`, `test/controllers/landing_contents_controller_test.rb` | sostituire literal distribuiti |
| L32 | controller `Brands::PercorsoIntegrato` e `Brands::Posturacorretta` | docs e cataloghi incrociati | lettura | `test/controllers/brands/percorso_integrato_controller_test.rb`; `Brands::PosturacorrettaController`: nessun test individuato | consolidare senza duplicare i profili |
| L33 | `AcademyHelper`, `ComponentsHelper` | root Markdown PosturaCorretta | lettura dinamica | nessun test individuato | aggiornare guardie sui percorsi |
| L34 | viste amministrative/editoriali | mostrano path e `source_path` | presentazione | nessun test individuato | aggiornare etichette dopo i resolver |
| L35 | test di servizi/controller | path correnti e fixture (17 file, vedi sotto) | verifica | — (sono essi stessi i test) | adeguare insieme ai lettori nello step 05 |

L30 è stata eliminata perché ripeteva i lettori di L16 e L17; la sua indicazione (mantenere
distinti progetti e Professional Brand) è confluita in quelle righe. L'ID non viene riassegnato.

Ricerca dei lettori, eseguita dalla radice del repository:

```text
F='--include=*.rb --include=*.erb --include=*.rake'
grep -rlE 'config/data' app lib $F                                       → 58 file
grep -rlE '"config",[[:space:]]*"data"' app lib $F                       → 3 file
grep -rlE 'config/data|"config",[[:space:]]*"data"|nodes\.yml' app lib $F → 67 file
grep -rlE 'config/data|"config",[[:space:]]*"data"|nodes\.yml' test      → 17 file
grep -rlE 'config/data' test                                             → 13 file
```

Il terzo pattern (67 file in `app/` e `lib/`) e il quarto (17 file in `test/`) sono la base della
matrice. I valori precedenti (64 e 14) non erano riproducibili e sono sostituiti da questi. Le
costruzioni dinamiche (glob, `join` interpolati, `source`, `source_path`, `content_path`) sono state
controllate leggendo le righe trovate dal terzo pattern. Alcuni YAML contengono a loro volta
`source_path`: devono essere trattati come riferimenti interni, non come lettori Ruby.

I 17 test di L35 sono: `test/controllers/admin/brands_controller_test.rb`,
`admin/markpostura_weeks_controller_test.rb`, `admin/metro_maps_controller_test.rb`,
`brands/percorso_integrato_controller_test.rb`,
`brands/rails4business/reusable_skills_controller_test.rb`,
`posturacorretta/learning_controller_test.rb`, `test/models/skill_product_test.rb`,
`test/services/brand_editorial/book_locator_test.rb`, `brand_editorial/repository_test.rb`,
`brand_node_snapshot_test.rb`, `changelog_repository_test.rb`,
`flowpulse_development_repository_test.rb`, `node_catalog_entry_writer_test.rb`,
`node_catalog_test.rb`, `posturacorretta/content_repository_test.rb`,
`skill_product_snapshot_test.rb` e `test/test_helper.rb`.

## 5. Duplicazioni, conflitti ed esclusioni

| Caso | Tipo | Sorgenti | Esito di classificazione |
|---|---|---|---|
| radice Node | decisione umana `DR` | `config/nodes.yml` (radice attuale `markpostura`) | radice di destinazione `flowpulse`; 5 `parent_slug` da cambiare in un piano dedicato, fuori da questo piano e dallo step 03 |
| snapshot Node | versioni divergenti | catalogo generale e tre `brands/*/nodes.yml` | catalogo completo canonico; estratti derivati; unione campi confermati |
| `prova` | residuo accidentale | snapshot PosturaCorretta | escluso dalla migrazione, conservato nella sorgente precedente per ora |
| PosturaCorretta | sovrapposizione semantica | `brands/posturacorretta/`, `posturacorretta/`, sito e libri legacy | ricomporre nel progetto PosturaCorretta per tipo |
| Percorso Integrato | sovrapposizione semantica | `brands/percorso-integrato/`, `percorso_integrato/`, dati PosturaCorretta | ricomporre nel progetto Percorso Integrato |
| Radioestesia | sovrapposizione semantica | `brands/radioestesia/`, `radioestesia/` | ricomporre come Professional Brand di Elisa Corubolo |
| Rails4Business | sovrapposizione/nome legacy | `brands/rails4business/`, `rails4b/` | ricomporre in `rails4business/` |
| MarkPostura | sovrapposizione semantica | `brands/markpostura/`, `markpostura/`, `sites/markpostura_it/` | ricomporre come Professional Brand |
| Davide Cattaneo | duplicazione di rappresentazione | Profile, insegnante, Percorso Integrato, bozza GeneraImpresa | mantenere Profile e affiliazioni; voce brand non canonica |
| libri | fallback e copie | `brands/.../books/`, `books/` | entrambi i libri a PosturaCorretta; escludere copie/fixture/legacy |
| 84 coppie libri | duplicazione byte-per-byte | soltanto `books/`: 6 `chapters/`↔`chapters copy/`, 78 `old_chapters_20260715/`↔`old-il-corpo-un-mondo-da-scoprire/` | non promuovere le copie; mantenere archivi dichiarati |
| copie in `brands/posturacorretta/courses/` | copia (versioni divergenti) | `inizia-con-posturacorretta/chapters/benefici-postura-corretta copy.md`, `copy 2.md`, `copy 3.md`, `incontro-salute-metodiche copy.md` | escluse dagli attivi; recuperabili dalla sorgente attuale |
| copie in `posturacorretta/guide/` | copia (originale assente) | `01_primo_mese/00_ultima_sconfitta copy.md`, `01_primo_mese/01_errori copy.md` | escluse dagli attivi; recuperabili dalla sorgente attuale |
| backup/copie PosturaCorretta | legacy informale | `home_old_backup.yml`, `taxonomies copy.yml` | esclusi dagli attivi |
| backup libro | backup | `il-corpo-un-mondo-da-scoprire/index.yml.bak` | escluso dagli attivi |
| metadati e segnaposto | residuo tecnico | `posturacorretta/.DS_Store`, `markpostura/contenuti/articoli/.gitkeep` | esclusi; nessuna migrazione |
| archivi libri | archivio intenzionale | `versions/`, `old_chapters_*` | conservati come archivio separato |
| fixture | fixture | `books/test-hidden-book/` | separata dai contenuti attivi |
| siti | ownership mescolata | `sites/` | generico a FlowPulse; sito specifico alla propria unità |
| `inside-adventure` | alias storico | route/riferimenti eventuali | `insideadventure` canonico; futuro 301 temporaneo fuori da questo step |
| Igiene Posturale | collisione semantica | progetto `igieneposturale`, corso `igiene-posturale` | mantenere distinti; voce brand incoerente da correggere dopo |

In tutto le copie sono 16, i backup 2, il legacy informale 82 file, le fixture 5 e i residui
tecnici 2: 107 file esclusi, oltre agli 80 file di archivio intenzionale.

## 6. Anomalie residue e temi rinviati

Non restano casi ambigui capaci di cambiare la struttura approvata. Restano anomalie operative da
correggere soltanto negli step pertinenti:

- **radice Node:** `config/nodes.yml` ha oggi `markpostura` come radice, mentre la decisione `DR`
  fissa `flowpulse`. La modifica dei 5 `parent_slug` e l'import nel database sono rinviati a un
  piano dedicato, fuori da questo piano e dallo step 03;
- **contraddizione con l'analisi:** il §6 dell'analisi afferma che non esistono file identici,
  mentre il controllo SHA-256 di questo inventario trova 84 coppie identiche, tutte in `books/`.
  Il dato valido è quello dell'inventario;
- **copie dentro cartelle attive:** sei file con `copy` nel nome erano stati inclusi in gruppi
  attivi; ora sono classificati come copie ed esclusi;
- `generaimpresa/brands.yml` rappresenta Davide come Professional Brand e usa
  `igiene-posturale` in modo incoerente;
- lo snapshot PosturaCorretta contiene `prova` e `position: 2` invece di 7; lo snapshot Corpo e
  Coscienza ha `position: 1` invece di 3;
- `book.rake` e `book_index_import.rake` contengono anche vecchi percorsi non presenti nello
  snapshot (`book_index.yml`, `book/`);
- alcune viste mostrano percorsi assoluti o letterali correnti;
- numerosi `source_path` YAML dovranno essere riscritti con lo spostamento;
- l'adeguamento dei lettori, dei test e dell'eventuale redirect HTTP appartiene allo step 05 o a
  step successivi, non a questa classificazione.

Database, account, ruoli, autorizzazioni, proprietà, deploy e produzione non sono stati censiti.

## 7. Appendice A — Matrice completa dei Node

Tutti i record seguenti sono presenti in `config/nodes.yml`, tranne `prova`, che compare solo
nell'estratto PosturaCorretta ed è riportato nell'ultima riga. Colonne:

- **Parent di destinazione:** valorizzato solo per i 5 Node che cambiano con `DR`; `=` indica un
  parent invariato;
- **Ramo:** testa del ramo nell'albero di destinazione (§3.2);
- **Estratto esistente:** `—` significa che non esiste un record concorrente nei tre snapshot;
- **Solo catalogo / Solo estratto:** campi presenti da una sola parte;
- **Decisione:** codici `A1`–`A12` del §5 dell'analisi e `DR`; `PB` = Professional Brand.

Le destinazioni sono abbreviate:

- `FP` = `flowpulse/nodes.yml` (catalogo completo, con `flowpulse` come radice);
- `R4B` = `rails4business/nodes.yml`;
- `IM` = `impegno/nodes.yml`;
- `GI` = `generaimpresa/nodes.yml`;
- `MP` = `generaimpresa/professional_brands/markpostura/nodes.yml` (include il Node `markpostura`);
- `RE` = `generaimpresa/professional_brands/radioestesia/nodes.yml`;
- `PC` = `generaimpresa/projects/posturacorretta/nodes.yml`;
- `PI` = `generaimpresa/projects/percorso-integrato/nodes.yml`;
- `IA`, `SV`, `IGP`, `GDC`, `CEC`, `CTP` = estratti dei progetti InsideAdventure, Svuotamente,
  Igieneposturale, Il Giardino del Corpo, Corpo e Coscienza e Cantachetipassa.

| Slug | Parent attuale | Parent di destinazione | Tipo | Ramo | Unità canonica | In `config/nodes.yml` | Estratto esistente | Solo catalogo | Solo estratto | Dest. | Decisione |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `markpostura` | — (radice attuale) | `generaimpresa` | `professional` | `markpostura` | PB MarkPostura | sì | — | — | — | `MP` | `DR`; `A3` |
| `flowpulse` | `markpostura` | — (radice) | `project` | `flowpulse` | FlowPulse | sì | — | — | — | `FP` | `DR` |
| `rails4business` | `markpostura` | `flowpulse` | `project` | `rails4business` | Rails4Business | sì | — | — | — | `R4B` | `DR` |
| `voglio-collaborare` | `rails4business` | = | `project` | `rails4business` | Rails4Business | sì | — | — | — | `R4B` | `A7` |
| `risorse-posturacorretta` | `posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `insegnanti-posturacorretta` | `risorse-posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `centri-posturacorretta` | `risorse-posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `metodiche-posturacorretta` | `risorse-posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `scuole-posturacorretta` | `risorse-posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `risorse-stato-di-salute` | `stato-di-salute` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `risorse-markpostura` | `markpostura` | = | `project` | `risorse-markpostura` | PB MarkPostura | sì | — | — | — | `MP` | `A3` |
| `risorse-rails4business` | `rails4business` | = | `project` | `rails4business` | Rails4Business | sì | — | — | — | `R4B` | `A7` |
| `articoli-markpostura` | `risorse-markpostura` | = | `project` | `risorse-markpostura` | PB MarkPostura | sì | — | — | — | `MP` | `A3` |
| `articoli-rails4business` | `risorse-rails4business` | = | `project` | `rails4business` | Rails4Business | sì | — | — | — | `R4B` | `A7` |
| `posturacorretta` | `markpostura` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | `brands/posturacorretta/nodes.yml` | `lane_container`, `map_color`, `map_placements`, `navigation`, `operator_roles`, `professional_owner_slug` | `position`, `view_type` | `PC` | `A7`: unione campi; `position` 7 (oggi 2); descrizione §3.3 |
| `stato-di-salute` | `inizia-percorso-integrato` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `dalla-posturacorretta-al-giardino-del-corpo` | `posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `corso-corpo-come-un-giardino` | `dalla-posturacorretta-al-giardino-del-corpo` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `corpo-come-un-giardino` | `corso-corpo-come-un-giardino` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `accesso-giardino-del-corpo-da-corpo-come-un-giardino` | `corpo-come-un-giardino` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `corso-le-tue-risorse` | `dalla-posturacorretta-al-giardino-del-corpo` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `le-tue-risorse` | `corso-le-tue-risorse` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `accesso-rails4business-da-le-tue-risorse` | `le-tue-risorse` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `percorso-integrato` | `markpostura` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `professionisti-salute-patologie-sintomi` | `con-chi-iniziare` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `professionisti-benessere-prevenzione-qualita-vita` | `con-chi-iniziare` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `educazione-alla-salute` | `con-chi-iniziare` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `paradigmi-scelta-cura` | `percorso-integrato` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `con-chi-iniziare` | `percorso-integrato` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `linee-guida-percorso-integrato` | `percorso-integrato` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `inizia-percorso-integrato` | `percorso-integrato` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `corso-il-tuo-stato-di-salute` | `stato-di-salute` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `il-tuo-stato-di-salute` | `corso-il-tuo-stato-di-salute` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `corso-percorso-integrato` | `percorso-integrato` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `lezione-percorso-integrato` | `corso-percorso-integrato` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `questionario-orientamento-stato-di-salute` | `stato-di-salute` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `comuni` | `risorse-stato-di-salute` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `centri` | `risorse-stato-di-salute` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `professioni` | `risorse-stato-di-salute` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `scuole-formazione-professionisti` | `risorse-stato-di-salute` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `stop-al-dolore` | `questionario-orientamento-stato-di-salute` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `prevenzione` | `stop-al-dolore` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `performance` | `prevenzione` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `percorso-benessere` | `performance` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `educazione-alla-salute-metodiche-posturali` | `percorso-benessere` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `accesso-posturacorretta-da-percorso-integrato` | `educazione-alla-salute-metodiche-posturali` | = | `project` | `percorso-integrato` | progetto Percorso Integrato | sì | — | — | — | `PI` | `A7` |
| `corso-introduzione-al-percorso-integrato` | `apprendimento-1-espressione` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `introduzione-al-percorso-integrato` | `corso-introduzione-al-percorso-integrato` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `apprendimento-1-espressione` | `posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `postura-e-fisiologia` | `la-prima-settimana-con-posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `introduzione-postura-e-fisiologia` | `postura-e-fisiologia` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `area-massaggio-terapie-manuali-tecniche-corporee` | `introduzione-postura-e-fisiologia` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `valutazione-mobilita-articolare` | `posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `area-movimento-postura-attivita-motoria` | `area-massaggio-terapie-manuali-tecniche-corporee` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `area-mente-postura-ascolto-consapevolezza` | `area-movimento-postura-attivita-motoria` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `percorso-salute-nutrire-il-corpo` | `area-mente-postura-ascolto-consapevolezza` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `area-alimentazione-postura-nutrimento-fisiologia` | `percorso-salute-nutrire-il-corpo` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `area-farmaci-postura-regolazione-medicamenti` | `percorso-salute-nutrire-il-corpo` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `rinforzo-muscolare` | `area-movimento-postura-attivita-motoria` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `sequenza-kinesiologia` | `rinforzo-muscolare` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `cinque-tibetani` | `sequenza-kinesiologia` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `otto-pezzi-di-brocato` | `cinque-tibetani` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `sequenza-yoga` | `otto-pezzi-di-brocato` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `sviluppo-movimento-bambini-dns` | `sequenza-yoga` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `animal-flow` | `sviluppo-movimento-bambini-dns` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `movimenti-arcaici` | `animal-flow` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `capoeira` | `movimenti-arcaici` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `tai-chi` | `capoeira` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `morfopsicologia` | `area-mente-postura-ascolto-consapevolezza` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `human-design` | `morfopsicologia` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `caycedo-sofrologia` | `human-design` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `corso-corpo-e-coscienza` | `caycedo-sofrologia` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `yoga-nozioni-avanzate` | `corso-corpo-e-coscienza` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `su-wen` | `yoga-nozioni-avanzate` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `siamo-fatti-di-parole` | `su-wen` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `potere-delle-storie` | `siamo-fatti-di-parole` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `efficacia-personale` | `potere-delle-storie` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `viaggio-dell-eroe` | `efficacia-personale` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `medicina-del-suono` | `viaggio-dell-eroe` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `teatro` | `medicina-del-suono` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `corso-il-giardino-del-corpo` | `teatro` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `bagno-di-foresta` | `corso-il-giardino-del-corpo` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `viaggio-sonoro` | `bagno-di-foresta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `cosa-stiamo-mangiando` | `area-alimentazione-postura-nutrimento-fisiologia` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `cosa-e-il-cibo` | `cosa-stiamo-mangiando` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `cibo-viene-dalla-terra` | `cosa-e-il-cibo` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `cibo-e-industrializzazione` | `cibo-viene-dalla-terra` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `cibo-trasmettere-energia` | `cibo-e-industrializzazione` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `medicina-dei-semplici` | `area-farmaci-postura-regolazione-medicamenti` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `medicina-mediterranea` | `medicina-dei-semplici` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `medicina-cinese` | `medicina-mediterranea` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `ayurveda` | `medicina-cinese` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `apprendimento-2-connessione` | `posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `categorie-generali` | `apprendimento-2-connessione` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `categorie-specifiche` | `apprendimento-2-connessione` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `condizioni-e-patologie` | `categorie-generali` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `eta` | `categorie-generali` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `attivita-e-contesti` | `categorie-specifiche` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `metodiche-posturali` | `apprendimento-2-connessione` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `sessanta-movimenti-alla-scrivania` | `attivita-e-contesti` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `corso-la-prima-settimana-con-posturacorretta` | `introduzione-al-percorso-integrato` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `la-prima-settimana-con-posturacorretta` | `corso-la-prima-settimana-con-posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `accesso-area-movimento-da-prima-settimana` | `introduzione-postura-e-fisiologia` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `accesso-area-mente-da-prima-settimana` | `introduzione-postura-e-fisiologia` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `pacchetto-gruppi` | `apprendimento-1-espressione` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `diventa-insegnante-posturacorretta` | `posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `about-posturacorretta` | `posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `partecipa-posturacorretta` | `posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `accesso-incontri-settimanali-da-partecipa` | `servizi-posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `accesso-trattamento-singolo-da-partecipa` | `servizi-posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `accesso-pacchetto-singolo-da-partecipa` | `servizi-posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `accesso-percorso-gruppo-da-partecipa` | `servizi-posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `accesso-diventa-insegnante-da-partecipa` | `servizi-posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `servizi-posturacorretta` | `posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `accesso-stato-salute-da-servizi` | `servizi-posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `accesso-mobilita-articolare-da-servizi` | `servizi-posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `accesso-percorso-integrato-da-servizi` | `servizi-posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `accesso-percorso-integrato-da-posturacorretta` | `posturacorretta` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `servizi-personalizzati-individuali` | `pacchetto-gruppi` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `trattamento-singolo` | `servizi-personalizzati-individuali` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `pacchetto-percorso-singolo` | `servizi-personalizzati-individuali` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `percorso-aziende-associazioni-sportive` | `pacchetto-gruppi` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `ilgiardinodelcorpo` | `markpostura` | = | `project` | `ilgiardinodelcorpo` | progetto Il Giardino del Corpo | sì | — | — | — | `GDC` | `A7` |
| `insideadventure` | `generaimpresa` | = | `project` | `insideadventure` | progetto InsideAdventure | sì | — | — | — | `IA` | `A10` |
| `corpoecoscienza` | `markpostura` | = | `project` | `corpoecoscienza` | progetto Corpo e Coscienza | sì | `brands/corpoecoscienza/nodes.yml` | `lane_container`, `professional_owner_slug` | `description`, `position`, `view_type` | `CEC` | `A7`: unione campi; `position` 3 (oggi 1) |
| `cantachetipassa` | `markpostura` | = | `project` | `cantachetipassa` | progetto Cantachetipassa | sì | `brands/cantachetipassa/nodes.yml` | `lane_container`, `professional_owner_slug` | `description`, `position`, `view_type` | `CTP` | `A7`: unione campi; `position` 1 |
| `ho-un-progetto` | `generaimpresa` | = | `project` | `ho-un-progetto` | GeneraImpresa | sì | — | — | — | `GI` | `A7` |
| `generaimpresa` | `markpostura` | `flowpulse` | `project` | `generaimpresa` | GeneraImpresa | sì | — | — | — | `GI` | `DR` |
| `impegno` | `markpostura` | `flowpulse` | `project` | `impegno` | Impegno | sì | — | — | — | `IM` | `DR` |
| `svuotamente` | `generaimpresa` | = | `project` | `svuotamente` | progetto Svuotamente | sì | — | — | — | `SV` | `A7` |
| `brand-in-costruzione` | `generaimpresa` | = | `project` | `brand-in-costruzione` | GeneraImpresa | sì | — | — | — | `GI` | `A4` |
| `igieneposturale` | `markpostura` | = | `project` | `igieneposturale` | progetto Igieneposturale | sì | — | — | — | `IGP` | `A11` |
| `igiene-posturale` | `area-massaggio-terapie-manuali-tecniche-corporee` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A11` |
| `accesso-corso-igiene-posturale-da-landing` | `igieneposturale` | = | `project` | `igieneposturale` | progetto Igieneposturale | sì | — | — | — | `IGP` | `A7` |
| `igiene-posturale-introduzione` | `igiene-posturale` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `igiene-posturale-mobilita-articolare` | `igiene-posturale-introduzione` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `igiene-posturale-punti-di-tensione` | `igiene-posturale-mobilita-articolare` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `igiene-posturale-vie-di-discesa` | `igiene-posturale-punti-di-tensione` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `igiene-posturale-recettori-sensoriali` | `igiene-posturale-vie-di-discesa` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `principi-di-fisioterapia` | `igiene-posturale-recettori-sensoriali` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `principi-di-fisioterapia-introduzione-riabilitazione-sistemi` | `principi-di-fisioterapia` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `principi-di-fisioterapia-sistema-respiratorio` | `principi-di-fisioterapia-introduzione-riabilitazione-sistemi` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `principi-di-fisioterapia-sistema-nervoso-urogenitale` | `principi-di-fisioterapia-sistema-respiratorio` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `principi-di-fisioterapia-sistema-muscolo-scheletrico` | `principi-di-fisioterapia-sistema-nervoso-urogenitale` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `principi-di-fisioterapia-sistema-cardiocircolatorio` | `principi-di-fisioterapia-sistema-muscolo-scheletrico` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `principi-di-fisioterapia-sistema-linfatico-digerente` | `principi-di-fisioterapia-sistema-cardiocircolatorio` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `principi-di-fisioterapia-approfondimento-fisioterapia` | `principi-di-fisioterapia-sistema-linfatico-digerente` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `biomeccanica-comportamentale-gds` | `principi-di-fisioterapia-sistema-linfatico-digerente` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `biomeccanica-comportamentale-gds-cinque-direzioni-movimento` | `biomeccanica-comportamentale-gds` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `biomeccanica-comportamentale-gds-catena-am` | `biomeccanica-comportamentale-gds-cinque-direzioni-movimento` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `biomeccanica-comportamentale-gds-catena-al` | `biomeccanica-comportamentale-gds-catena-am` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `biomeccanica-comportamentale-gds-catena-pm` | `biomeccanica-comportamentale-gds-catena-al` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `biomeccanica-comportamentale-gds-catena-pl` | `biomeccanica-comportamentale-gds-catena-pm` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `biomeccanica-comportamentale-gds-catene-pa-ap` | `biomeccanica-comportamentale-gds-catena-pl` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `biomeccanica-comportamentale-gds-approfondimento-gds` | `biomeccanica-comportamentale-gds-catene-pa-ap` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `principi-di-osteopatia` | `biomeccanica-comportamentale-gds-catene-pa-ap` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `principi-di-osteopatia-disfunzioni-cosa-sono` | `principi-di-osteopatia` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `principi-di-osteopatia-sistema-fasciale` | `principi-di-osteopatia-disfunzioni-cosa-sono` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `principi-di-osteopatia-sistema-viscerale` | `principi-di-osteopatia-sistema-fasciale` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `principi-di-osteopatia-sistema-cranio-sacrale` | `principi-di-osteopatia-sistema-viscerale` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `principi-di-osteopatia-sistema-neurovegetativo` | `principi-di-osteopatia-sistema-cranio-sacrale` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `principi-di-osteopatia-introduzione-pnei` | `principi-di-osteopatia-sistema-neurovegetativo` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `principi-di-osteopatia-approfondimento-osteopatia` | `principi-di-osteopatia-introduzione-pnei` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `introduzione-al-metodo-corpo-e-coscienza` | `principi-di-osteopatia-introduzione-pnei` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `introduzione-al-metodo-corpo-e-coscienza-due-circolazioni` | `introduzione-al-metodo-corpo-e-coscienza` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `introduzione-al-metodo-corpo-e-coscienza-tre-centri-gravita` | `introduzione-al-metodo-corpo-e-coscienza-due-circolazioni` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `introduzione-al-metodo-corpo-e-coscienza-quattro-tipi-movimento` | `introduzione-al-metodo-corpo-e-coscienza-tre-centri-gravita` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `introduzione-al-metodo-corpo-e-coscienza-cinque-elementi` | `introduzione-al-metodo-corpo-e-coscienza-quattro-tipi-movimento` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `introduzione-al-metodo-corpo-e-coscienza-sei-coppie-meridiani` | `introduzione-al-metodo-corpo-e-coscienza-cinque-elementi` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `introduzione-al-metodo-corpo-e-coscienza-sette-centri-neurolinfatici` | `introduzione-al-metodo-corpo-e-coscienza-sei-coppie-meridiani` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `introduzione-al-metodo-corpo-e-coscienza-approfondimento-corpo-coscienza` | `introduzione-al-metodo-corpo-e-coscienza-sette-centri-neurolinfatici` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `introduzione-alla-kinesiologia-applicata` | `introduzione-al-metodo-corpo-e-coscienza-sette-centri-neurolinfatici` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `introduzione-kinesiologia-sequenza` | `introduzione-alla-kinesiologia-applicata` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `altre-metodiche-posturali` | `introduzione-kinesiologia-sequenza` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `altre-metodiche-posturali-sintesi-percorso` | `altre-metodiche-posturali` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `accesso-categoria-metodiche-da-altre-metodiche` | `altre-metodiche-posturali` | = | `project` | `posturacorretta` | progetto PosturaCorretta | sì | — | — | — | `PC` | `A7` |
| `radioestesia` | `brand-in-costruzione` | = | `professional` | `radioestesia` | PB Radioestesia | sì | — | — | — | `RE` | `A4` |
| `prova` | `posturacorretta` (solo estratto) | — | `project` | — | nessuna | no | `brands/posturacorretta/nodes.yml` | — | record intero | escluso | `A6`: residuo, non migrato, non eliminato ora |

Totali per destinazione: `FP` 1, `R4B` 4, `IM` 1, `GI` 3, `IA` 1, `SV` 1, `RE` 1, `MP` 3, `PC`
132, `PI` 25, `IGP` 2, `GDC` 1, `CEC` 1, `CTP` 1 = 177; `prova` escluso.

## 8. Appendice B — Slug rimossi ed esclusioni Node

I 27 `removed_slugs` non sono Node attivi e restano nel catalogo completo come memoria di
rimozione:

`accesso-area-massaggio-da-postura-e-fisiologia`,
`accesso-area-massaggio-da-prima-settimana`, `lezione-1-inizia-con-posturacorretta`,
`programma-area-massaggio-recupero`, `programma-igiene-posturale`,
`programma-principi-di-fisioterapia`, `programma-biomeccanica-comportamentale-gds`,
`programma-principi-di-osteopatia`, `programma-introduzione-corpo-e-coscienza`,
`programma-introduzione-kinesiologia-applicata`, `programma-altre-metodiche-posturali`,
`area-massaggio-orientarsi`, `accesso-fisioterapia-da-primo-incontro`,
`accesso-gds-da-primo-incontro`, `accesso-osteopatia-da-primo-incontro`,
`accesso-corpo-coscienza-da-primo-incontro`, `accesso-kinesiologia-da-primo-incontro`,
`fisioterapia`, `gds`, `osteopatia`, `mezieres`, `rpg`, `souchard`, `feldenkrais`, `alexander`,
`kinesiologia-applicata`, `bioritmi-corpo-coscienza`.

Il solo record Node presente negli snapshot ma assente dal catalogo completo è `prova`: è
classificato come residuo accidentale escluso, non come `removed_slug`, e ha una riga propria
nell'Appendice A.

## 9. Criteri di completamento verificati

- 177 Node attivi classificati singolarmente, più la riga di `prova`, e 27 `removed_slugs` separati;
- quattro record snapshot confrontati, incluso `prova`;
- 842 file sotto `config/data/` riconciliati per radice e formato, ciascuno coperto una sola volta;
- destinazione o esclusione indicata per ogni gruppo, con lettori, decisione e note per riga;
- copie, backup, legacy, fixture, residui tecnici e archivi distinti;
- lettori, scrittori, fallback e riferimenti dinamici associati alle famiglie di sorgenti e ai test
  esistenti;
- duplicati byte-per-byte distinti dalle sovrapposizioni semantiche;
- decisioni confermate nell'analisi e decisione `DR` applicate;
- nessuno spostamento o aggiornamento applicativo eseguito.
