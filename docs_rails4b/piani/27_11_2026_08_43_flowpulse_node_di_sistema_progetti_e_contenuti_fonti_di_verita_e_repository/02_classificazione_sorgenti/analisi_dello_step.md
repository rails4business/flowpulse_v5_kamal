# Analisi dello step 02_classificazione_sorgenti

Piano: `28_11_2026_08_53_1_flowpulse_e_generaimpresa_struttura_canonica_di_node_content_progetti_e_ammini.yml`
Step: **02_classificazione_sorgenti — Classificare i Node e Content locali esistenti**
Data: 2 dicembre 2026

## 1. Obiettivo

Classificare, senza spostarli:

- il catalogo Node attuale in `config/nodes.yml`;
- gli estratti Node presenti sotto `config/data/brands/*/nodes.yml`;
- le aree pertinenti di `config/data/` che contengono Node, Content Markdown o configurazioni;
- i lettori che dipendono dai percorsi attuali;
- duplicazioni, destinazione canonica proposta e casi ambigui.

La classificazione deve preparare gli step 03–05, mantenendo come riferimento la struttura
approvata nello step 01:

```text
config/source_flowpulse/
├── flowpulse/
│   └── profiles/index.yml
├── rails4business/
├── impegno/
└── generaimpresa/
    ├── professional_brands/<brand-slug>/
    └── projects/<project-slug>/
```

Questo step non crea tale albero, non sposta o elimina file, non modifica lettori e non estende il
censimento a database, autenticazione, BrandAccess, ruoli, deploy o produzione. Il registro
editoriale condiviso dei profili è incluso soltanto per classificare le persone già referenziate
dalle sorgenti, senza censire account, autorizzazioni o dati privati.

## 2. Stato attuale

### 2.1 Catalogo Node generale

`config/nodes.yml` è un documento YAML per ambiente. Il blocco `default` contiene:

- 177 Node;
- 2 Node `professional` e 175 Node `project`;
- 27 `removed_slugs`;
- un'unica radice, `markpostura`;
- alias YAML usati dai blocchi `development`, `test` e `production`.

Tutti i 177 Node appartengono all'albero di `markpostura`. I sottoalberi dei figli diretti sono:

| Figlio diretto di `markpostura` | Node nel sottoalbero | Destinazione proposta dell'estratto |
|---|---:|---|
| `flowpulse` | 1 | `flowpulse/nodes.yml` come parte del catalogo completo |
| `rails4business` | 4 | `rails4business/nodes.yml` |
| `risorse-markpostura` | 2 | estratto del Professional Brand MarkPostura |
| `posturacorretta` | 132 | `generaimpresa/projects/posturacorretta/nodes.yml` |
| `percorso-integrato` | 25 | `generaimpresa/projects/percorso-integrato/nodes.yml` |
| `ilgiardinodelcorpo` | 1 | `generaimpresa/projects/ilgiardinodelcorpo/nodes.yml` |
| `corpoecoscienza` | 1 | `generaimpresa/projects/corpoecoscienza/nodes.yml` |
| `cantachetipassa` | 1 | `generaimpresa/projects/cantachetipassa/nodes.yml` |
| `generaimpresa` | 6 | `generaimpresa/nodes.yml` più estratti dei progetti da distinguere |
| `impegno` | 1 | `impegno/nodes.yml` |
| `igieneposturale` | 2 | `generaimpresa/projects/igieneposturale/nodes.yml` |

Sotto `generaimpresa` si trovano:

| Ramo | Node nel sottoalbero | Classificazione proposta |
|---|---:|---|
| `ho-un-progetto` | 1 | GeneraImpresa generale: `generaimpresa/nodes.yml` |
| `insideadventure` | 1 | progetto: `generaimpresa/projects/insideadventure/nodes.yml` |
| `svuotamente` | 1 | progetto: `generaimpresa/projects/svuotamente/nodes.yml` |
| `brand-in-costruzione` → `radioestesia` | 2 | `brand-in-costruzione` resta strutturale in `generaimpresa/nodes.yml`; Radioestesia è un Professional Brand |

La destinazione canonica completa resta sempre
`config/source_flowpulse/flowpulse/nodes.yml`. I file Node delle aree e dei progetti saranno
estratti derivati: la tabella classifica il perimetro degli estratti, non crea fonti autonome.
Il catalogo completo conserva i campi generali di navigazione e mappa; gli estratti non diventano
fonti concorrenti.

### 2.2 Estratti Node già presenti

Esistono soltanto tre file `config/data/brands/*/nodes.yml`:

| File | Node | Rapporto con `config/nodes.yml` |
|---|---:|---|
| `brands/cantachetipassa/nodes.yml` | 1 | stesso slug, campi divergenti |
| `brands/corpoecoscienza/nodes.yml` | 1 | stesso slug, campi divergenti |
| `brands/posturacorretta/nodes.yml` | 2 | `posturacorretta` divergente; `prova` assente dal catalogo generale |

Le divergenze non sono soltanto di formato:

- `cantachetipassa` e `corpoecoscienza` perdono rispetto al catalogo generale
  `lane_container` e `professional_owner_slug`, ma aggiungono `description`, `position` e
  `view_type`;
- l'estratto `posturacorretta` non contiene `lane_container`, `map_color`,
  `professional_owner_slug`, `operator_roles`, `navigation` e `map_placements`, ma aggiunge
  `position` e `view_type`;
- il Node `prova` esiste soltanto nell'estratto PosturaCorretta.

Questi file sono quindi fonti concorrenti di fatto, non estratti riproducibili dal catalogo
generale attuale. Lo step deve registrarli come conflitti da risolvere prima della generazione
degli estratti canonici; non deve scegliere silenziosamente quale variante conservare.

### 2.3 Dimensione e composizione di `config/data`

Il censimento rileva 842 file: 551 Markdown, 287 YAML/YML e 4 altri file. Ripartizione per area:

| Area corrente | File | Composizione principale |
|---|---:|---|
| `books/` | 242 | 234 Markdown, 6 YAML, 2 backup `.bak` |
| `brands/` | 263 | 185 Markdown, 78 YAML |
| `posturacorretta/` | 271 | 96 Markdown, 174 YAML, 1 altro file |
| `rails4b/` | 26 | 21 Markdown, 5 YAML |
| `markpostura/` | 12 | 9 Markdown, 2 YAML, 1 altro file |
| `radioestesia/` | 6 | 5 Markdown, 1 YAML |
| `sites/` | 9 | 1 Markdown, 8 YAML |
| `flowpulse/` | 4 | 4 YAML |
| `generaimpresa/` | 3 | 3 YAML |
| `percorso_integrato/` | 2 | 2 YAML |
| `discovery/`, `performance/`, `people/`, `contents_published_on.yml` | 4 | 4 YAML |

La sola cartella `brands/` contiene 13 unità:

| Unità corrente | File | Contenuti principali | Destinazione proposta |
|---|---:|---|---|
| `flowpulse` | 14 | changelog, development | `flowpulse/contents/` |
| `rails4business` | 17 | changelog, contents, course | `rails4business/contents/` |
| `impegno` | 6 | changelog | `impegno/contents/` |
| `generaimpresa` | 5 | changelog, course | `generaimpresa/contents/` |
| `markpostura` | 11 | changelog, contents | `generaimpresa/professional_brands/markpostura/` |
| `posturacorretta` | 139 | courses, contents, books, changelog, development, Node/editorial | `generaimpresa/projects/posturacorretta/` |
| `percorso-integrato` | 33 | docs, changelog, editorial, scheda esempio | `generaimpresa/projects/percorso-integrato/` |
| `cantachetipassa` | 19 | accordion, changelog, development, Node | `generaimpresa/projects/cantachetipassa/` |
| `corpoecoscienza` | 8 | pages, professionals, site, Node | `generaimpresa/projects/corpoecoscienza/` |
| `radioestesia` | 3 | changelog | `generaimpresa/professional_brands/radioestesia/contents/` |
| `svuotamente` | 2 | changelog | `generaimpresa/projects/svuotamente/contents/` |
| `igieneposturale` | 2 | changelog | `generaimpresa/projects/igieneposturale/contents/` |
| `ilgiardinodelcorpo` | 3 | changelog | `generaimpresa/projects/ilgiardinodelcorpo/contents/` |

### 2.4 Classificazione delle radici esterne a `brands/`

| Sorgente corrente | Natura | Destinazione proposta | Note |
|---|---|---|---|
| `flowpulse/` | cataloghi di contenuti, esperienze, gerarchia e progetti | `flowpulse/settings/`, salvo contenuti individuati nel dettaglio | configurazioni trasversali |
| `generaimpresa/` | `brands.yml`, `brands_in_costruzione.yml`, `projects.yml` | `generaimpresa/settings/` | registri dell'area, non singoli progetti |
| `rails4b/` | articoli/guide Markdown e cataloghi YAML | `rails4business/contents/` e `rails4business/settings/` | il nome corrente non coincide con lo slug canonico della cartella |
| `posturacorretta/` | accademia, guide, articoli, eventi, metodiche, programmi, progetti e configurazioni | `generaimpresa/projects/posturacorretta/contents/` e `settings/` | si sovrappone a `brands/posturacorretta/` |
| `percorso_integrato/` | `site.yml`, `comuni.yml` | `generaimpresa/projects/percorso-integrato/settings/` | underscore corrente contro slug con trattino |
| `radioestesia/` | 5 contenuti Markdown e `site.yml` | `generaimpresa/professional_brands/radioestesia/contents/` e `settings/` | Professional Brand di Elisa Corubolo; si sovrappone a `brands/radioestesia/` |
| `markpostura/` | contenuti, settimane, timeline | `generaimpresa/professional_brands/markpostura/` | Professional Brand, distinto dal profilo personale |
| `discovery/` | catalogo domini | `flowpulse/settings/discovery/` | trasversale |
| `performance/` | budget per dominio | `flowpulse/settings/performance/` | trasversale |
| `sites/` | configurazioni e pagine per sito | configurazioni tecniche generiche in `flowpulse/settings/sites/`; siti specifici nell'unità indicata da `site.node_slug` | MarkPostura nel proprio Professional Brand; PosturaCorretta nel proprio progetto |
| `contents_published_on.yml` | registro trasversale di pubblicazione | `flowpulse/settings/` | referenzia Content di più unità |
| `books/` | libri globali, vecchie copie e fixture | libri attivi nell'unità editoriale; archivi e fixture fuori dalle sorgenti attive | esiste già un fallback legacy esplicito nel lettore |
| `people/profiles.yml` | metadati pubblici condivisi delle persone | eccezione canonica `flowpulse/profiles/index.yml` | identità e affiliazioni editoriali, non account o autorizzazioni |

### 2.5 Lettori dei Node

Lettori/scrittori diretti di `config/nodes.yml`:

- `app/services/node_catalog.rb`;
- `app/services/node_catalog_entry_writer.rb` (scrittura testuale del file);
- `app/services/metro_catalog_exporter.rb`;
- `app/services/metro_map_catalog.rb`;
- `app/controllers/concerns/public_node_presentation.rb`;
- `lib/tasks/nodes.rake`;
- viste/form amministrativi che mostrano il percorso;
- test principali in `test/services/node_catalog_test.rb` e
  `test/services/node_catalog_entry_writer_test.rb`.

Il lettore degli estratti è `app/services/brand_node_snapshot.rb`, che costruisce il percorso
`config/data/brands/<brand-slug>/nodes.yml`. I relativi test sono in
`test/services/brand_node_snapshot_test.rb`.

### 2.6 Lettori di Content e configurazioni

I lettori generici o trasversali principali sono:

- `ContentCatalog`, `DomainContentCatalog`, `DomainEventCatalog`;
- `ChangelogRepository`, `FlowpulseDevelopmentRepository`;
- `BrandEditorial::Repository`, `BrandEditorial::BookLocator`;
- `Editorial::SiteRepository`, `Pwa::SiteConfig`;
- `ContentPublishedOn`;
- `PublicDiscovery::DomainCatalog`, `Performance::DomainBudgetCatalog`;
- `DomainArchitectureAudit`;
- `lib/tasks/contents.rake`.

Lettori specifici di area/progetto includono:

- `GeneraImpresaCatalog`, `FlowpulseProjectRegistry`, `PersonProfileCatalog`;
- `ReusableSkillSnapshot`, `SkillProductSnapshot`;
- `CorpoECoscienzaCatalog`;
- `PercorsoIntegratoCatalog` e il relativo controller;
- `Posturacorretta::ContentRepository`, `HomeCourseCatalog`, `AcademyCurriculum`,
  `PosturacorrettaMethodologies`, `PosturacorrettaTaxonomies`, `Posturacorretta::Listino`,
  `PosturacorrettaProjectCatalog`, `MarkposturaWeekPlan`;
- controller, helper e viste PosturaCorretta che aprono direttamente file sotto
  `config/data/posturacorretta/`.

Sono stati trovati almeno 45 file Ruby applicativi con riferimenti letterali a `config/data`.
Oltre ai repository, molti controller e helper costruiscono percorsi direttamente: il riordino
non potrà essere coperto modificando un solo root resolver.

## 3. Scostamento rispetto all'obiettivo

La struttura canonica è definita, ma le sorgenti correnti non sono ancora classificabili con una
semplice rinomina perché:

1. `config/nodes.yml` è contemporaneamente catalogo, configurazione per ambiente e sorgente
   modificata da servizi amministrativi;
2. i tre `brands/*/nodes.yml` divergono dal catalogo generale e uno contiene il residuo accidentale
   `prova`, escluso dalle future sorgenti canoniche;
3. gli stessi progetti occupano più radici, in particolare `brands/posturacorretta/` più
   `posturacorretta/`, `brands/percorso-integrato/` più `percorso_integrato/`, e
   `brands/radioestesia/` più `radioestesia/`;
4. `config/data/brands/` usa una tassonomia per brand, mentre altre radici usano area funzionale,
   dominio, progetto o tipo di contenuto;
5. configurazioni trasversali e specifiche di progetto sono mescolate in `sites/`, `books/` e in
   alcuni cataloghi;
6. numerosi lettori incorporano i percorsi correnti;
7. copie, backup, fixture e archivi storici non devono essere promossi a sorgenti canoniche;
8. profilo personale, Professional Brand e affiliazione editoriale sono concetti distinti e le
   sorgenti correnti talvolta li sovrappongono.

L'implementazione dello step 02 dovrà quindi produrre una matrice completa almeno a livello di
file o gruppo omogeneo, con colonne: sorgente, tipo, unità canonica, destinazione, lettori,
duplicato/conflitto, decisione e note. Nessun file va spostato nello step.

## 4. File coinvolti

### Sorgenti da censire

- `config/nodes.yml`;
- `config/data/brands/**`;
- `config/data/flowpulse/**`;
- `config/data/generaimpresa/**`;
- `config/data/rails4b/**`;
- `config/data/posturacorretta/**`;
- `config/data/percorso_integrato/**`;
- `config/data/radioestesia/**`;
- `config/data/markpostura/**`;
- `config/data/books/**`;
- `config/data/discovery/**`, `performance/**`, `sites/**`;
- `config/data/contents_published_on.yml`;
- `config/data/people/profiles.yml`, limitatamente ai metadati pubblici e alle affiliazioni
  editoriali necessarie alla classificazione.

### Lettori da associare alle sorgenti

- servizi, modelli, controller e helper elencati nei §2.5–2.6;
- task `lib/tasks/nodes.rake`, `contents.rake`, `youtube.rake` e task dei libri;
- test che fissano i percorsi correnti o caricano fixture da `config/data`.

### Unico output autorizzato nell'implementazione dello step

Un inventario di classificazione sotto la cartella documentale dello step 02, senza modificare
sorgenti, codice o piano. Il nome e formato preciso dell'inventario possono essere scelti durante
l'implementazione, purché restino leggibili e verificabili e non diventino una nuova fonte dati
dell'applicazione.

## 5. Decisioni di classificazione confermate

Le ambiguità emerse dal censimento sono state esaminate singolarmente e risolte come segue. Queste
sono decisioni per gli step successivi, non spostamenti effettuati nello step 02.

1. **Profilo, Professional Brand e affiliazione.** Sono entità distinte. Il profilo identifica la
   persona; il Professional Brand è una sua unità editoriale facoltativa; le affiliazioni collegano
   il profilo a PosturaCorretta, Rails4Business, GeneraImpresa o Percorso Integrato. Una persona può
   appartenere a una o più reti senza possedere un Professional Brand.
2. **Registro condiviso dei profili.** È approvata l'eccezione
   `config/source_flowpulse/flowpulse/profiles/index.yml`, direttamente sotto FlowPulse. Conterrà
   soltanto metadati pubblici condivisi, affiliazioni editoriali e gli eventuali
   `professional_brand_slugs`. Non conterrà password, email private, `BrandAccess`,
   `RoleAssignment`, autorizzazioni o ownership dei progetti. I contenuti delle singole unità
   referenzieranno `profile_slug` senza duplicare l'identità.
3. **MarkPostura.** È un Professional Brand e va in
   `generaimpresa/professional_brands/markpostura/`; `risorse-markpostura` appartiene al relativo
   estratto. Non è un progetto GeneraImpresa generico.
4. **Radioestesia.** È il Professional Brand di Elisa Corubolo, non il suo profilo personale e non
   un progetto. Va in `generaimpresa/professional_brands/radioestesia/`. Elisa può essere affiliata
   alle reti professionali anche senza un Node professionale personale distinto.
   `brand-in-costruzione` resta un Node strutturale interno in `generaimpresa/nodes.yml`, mentre
   `brands_in_costruzione.yml` resta una configurazione di GeneraImpresa.
5. **Davide Cattaneo.** È un profilo condiviso, insegnante PosturaCorretta e professionista di
   Percorso Integrato. La sua pagina professionale appartiene a Percorso Integrato: non ha un
   dominio né un Professional Brand autonomo. La voce `davide-cattaneo` in
   `generaimpresa/brands.yml` è una rappresentazione provvisoria/duplicata e non una sorgente
   canonica di Professional Brand.
6. **Node `prova`.** È un residuo accidentale presente soltanto nell'estratto PosturaCorretta. Non
   esiste nel catalogo Node né nell'albero PosturaCorretta verificato e va escluso dalla migrazione
   e dagli estratti canonici; non viene eliminato nello step 02.
7. **Catalogo Node ed estratti.** `flowpulse/nodes.yml` sarà il catalogo completo canonico; gli
   estratti di area e progetto saranno derivati. Il catalogo conserva i campi generali, inclusi
   `lane_container`, owner, ruoli operatore, navigazione e mappa. Per i tre Node divergenti si
   conservano le descrizioni editoriali degli snapshot e le posizioni correnti verificate:
   `cantachetipassa` 1, `corpoecoscienza` 3, `posturacorretta` 7. Per PosturaCorretta la descrizione
   approvata è: “Non è solo stare ben dritti con la schiena. Salute perfetta con PosturaCorretta.
   Con le metodiche posturali impara a conoscere come funziona il tuo corpo e come riattivare la
   tua fisiologia.” Il `view_type` predefinito può essere omesso.
8. **Libri.** `postura-corretta-in-un-mese` e `il-corpo-un-mondo-da-scoprire` appartengono
   editorialmente a PosturaCorretta, con MarkPostura autore, e vanno in
   `generaimpresa/projects/posturacorretta/contents/books/<slug>/`. `versions/` e
   `old_chapters_*` sono archivi intenzionali; copie, backup, `.bak`, `old-*`, `chapters copy/` e
   `test-hidden-book` non sono sorgenti attive e non vanno promossi nella struttura canonica.
9. **Siti.** Il sito segue `site.node_slug`. Le impostazioni generiche dei siti restano tecniche e
   trasversali in FlowPulse; `markpostura_it` va nel Professional Brand MarkPostura e
   `posturacorretta_it` nel progetto PosturaCorretta.
10. **Nomi canonici.** Si usano `rails4business` e `percorso-integrato`. Le chiavi di sito come
    `markpostura_it` e `posturacorretta_it` restano identificatori tecnici. Per Inside Adventure si
    uniforma tutto a `insideadventure`, con destinazione
    `generaimpresa/projects/insideadventure/`; `/inside-adventure` potrà sopravvivere soltanto come
    redirect HTTP 301 temporaneo e non come nome nelle sorgenti attive.
11. **Igiene Posturale.** `igieneposturale` identifica progetto, Brand e dominio e va in
    `generaimpresa/projects/igieneposturale/`. `igiene-posturale` identifica invece il corso di
    PosturaCorretta e resta nei relativi `contents/courses/`. L'uso di `igiene-posturale` come brand
    in `generaimpresa/brands.yml` è classificato come incoerenza da correggere nello step
    pertinente.
12. **Copie e archivi.** `versions/` e `old_chapters_*` restano archivi intenzionali. File con
    `copy`, `backup`, `.bak` o `old-*` sono legacy non strutturato: restano recuperabili nelle
    sorgenti precedenti ma non vengono migrati tra le sorgenti canoniche attive. Le fixture devono
    essere separate dai contenuti attivi.

## 6. Duplicazioni e sovrapposizioni da registrare

- Node ripetuti tra catalogo generale ed estratti di Cantachetipassa, Corpo e Coscienza e
  PosturaCorretta, con contenuti divergenti;
- progetto PosturaCorretta distribuito tra `brands/posturacorretta/` e `posturacorretta/`;
- Percorso Integrato distribuito tra `brands/percorso-integrato/`, `percorso_integrato/` e dati
  collegati dentro PosturaCorretta;
- Radioestesia distribuita tra `brands/radioestesia/` e `radioestesia/`, da ricomporre come
  Professional Brand;
- Rails4Business distribuito tra `brands/rails4business/` e `rails4b/`;
- MarkPostura distribuito tra `brands/markpostura/`, `markpostura/` e `sites/markpostura_it/`, da
  ricomporre come Professional Brand;
- Davide Cattaneo rappresentato contemporaneamente nel registro persone, in PosturaCorretta, in
  Percorso Integrato e come bozza di brand GeneraImpresa: quest'ultima non è canonica;
- libri presenti sia sotto `brands/<brand>/books/` sia nella radice legacy `books/`;
- file indicati esplicitamente come copie o backup.

Il controllo per hash non ha evidenziato gruppi di file interamente identici nell'attuale
`config/data`; “duplicazione” indica quindi soprattutto sovrapposizione semantica o versioni
divergenti, non copie byte-per-byte.

## 7. Rischi

1. **Perdita di campi Node.** Trattare gli estratti esistenti come copie del generale eliminerebbe
   campi presenti soltanto negli estratti; il contrario eliminerebbe navigazione, mappe e altri
   campi del generale.
2. **Classificazione troppo larga.** Spostare una radice intera come `sites/`, `books/` o
   `posturacorretta/` può mescolare configurazioni, contenuti attivi, backup e fixture.
3. **Lettori nascosti.** Percorsi costruiti dinamicamente o salvati come `source_path` nei YAML
   possono sfuggire a una ricerca dei soli literal Ruby.
4. **Rottura dei riferimenti interni.** Cataloghi YAML, front matter e file indice possono
   referenziare percorsi relativi che cambiano significato dopo lo spostamento.
5. **Promozione di materiale storico.** File `copy`, `backup`, `.bak`, `old-*` e fixture di test
   possono essere scambiati per sorgenti attive.
6. **Sconfinamento.** La classificazione editoriale di `people/profiles.yml`, dei campi
   owner/responsible e delle affiliazioni può indurre a modificare account, proprietà o accessi,
   temi esclusi dal piano corrente. Il registro canonico dei profili deve rimanere pubblico e
   descrittivo.
7. **Inventario non verificabile.** Una classificazione soltanto per cartella non coprirebbe le
   eccezioni interne; una classificazione file per file senza raggruppamenti sarebbe invece
   difficile da revisionare. Serve una matrice gerarchica con gruppi omogenei ed eccezioni.

## 8. Test attesi per l'implementazione dello step

Lo step non modifica codice applicativo, ma l'inventario deve essere verificato con controlli
automatici in sola lettura:

1. caricamento di `config/nodes.yml` con alias YAML abilitati;
2. conteggio invariato: 177 Node e 27 `removed_slugs`;
3. caricamento dei tre `brands/*/nodes.yml` e confronto per slug/campo con il catalogo generale;
4. copertura di tutti gli 842 file correnti sotto `config/data/`, senza righe duplicate e senza
   file non classificati se non esplicitamente marcati esclusi o legacy;
5. conteggi per area, estensione e destinazione proposta riconciliati con il filesystem;
6. ricerca dei lettori di ogni percorso sorgente e segnalazione dei riferimenti dinamici;
7. elenco separato di copie, backup, fixture e materiale storico;
8. verifica che nessun file sotto `config/nodes.yml`, `config/data/`, codice o piano YAML sia stato
   modificato;
9. verifica Markdown e `git diff --check` sull'unico inventario prodotto.

Non sono necessari test Rails completi perché non cambia il comportamento dell'applicazione. I
test applicativi dei lettori saranno pertinenti allo step 05.

## 9. Modalità consigliata

**Implementazione diretta completa.**

Motivazione:

- l'obiettivo e la struttura di destinazione sono già definiti;
- non servono decisioni preliminari che cambino il perimetro del censimento;
- il volume è elevato (177 Node, 842 file, almeno 45 lettori applicativi), quindi una
  implementazione breve non garantirebbe copertura né tracciabilità;
- le ambiguità individuate sono state risolte tramite decisioni umane e non richiedono un nuovo
  progetto;
- una matrice completa e verificata è necessaria per rendere sicuri gli spostamenti degli step
  03–04 e l'adeguamento dei lettori nello step 05.

La modalità completa deve restare documentale: nessuno spostamento, nessuna correzione dei dati e
nessuna modifica dei lettori.
