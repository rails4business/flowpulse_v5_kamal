# Processo di implementazione dello step 02_classificazione_sorgenti

Piano: `28_11_2026_08_53_1_flowpulse_e_generaimpresa_struttura_canonica_di_node_content_progetti_e_ammini.yml`

Step: **02_classificazione_sorgenti — Classificare i Node e Content locali esistenti**

Modalità approvata nel piano: **implementazione completa**

Data: 2 dicembre 2026

## 1. Risultato da produrre

Produrre un inventario documentale completo e verificabile delle sorgenti locali attuali, senza
spostare, rinominare, correggere o eliminare alcun file applicativo.

L'inventario dovrà classificare:

- `config/nodes.yml` e i relativi estratti Node;
- le aree pertinenti di `config/data/`;
- i lettori e gli eventuali scrittori che dipendono dai percorsi attuali;
- duplicazioni, sovrapposizioni, conflitti, archivi, copie, backup e fixture;
- l'unità canonica e la destinazione proposta per ciascun file o gruppo omogeneo;
- le decisioni già confermate nell'analisi e ogni nuova anomalia oggettiva eventualmente emersa.

L'artefatto da creare durante l'implementazione sarà:

```text
docs_rails4b/piani/
└── 28_11_2026_08_53_1_flowpulse_e_generaimpresa_struttura_canonica_di_node_content_progetti_e_ammini/
    └── 02_classificazione_sorgenti/
        └── inventario_classificazione_sorgenti.md
```

L'inventario sarà un documento di passaggio per gli step 03–05, non una sorgente letta
dall'applicazione.

## 2. Vincoli operativi

Durante l'implementazione:

- non creare `config/source_flowpulse/` e non effettuare spostamenti;
- non modificare `config/nodes.yml`, alcun file sotto `config/data/`, codice o test;
- non modificare il piano YAML, l'analisi o questo processo;
- non intervenire su database, autenticazione, account, ruoli, `BrandAccess`, autorizzazioni,
  schema, deploy o produzione;
- non risolvere incoerenze modificando le sorgenti: registrarle nell'inventario;
- non eseguire commit, push o deploy;
- usare soltanto controlli in lettura, salvo la scrittura dell'inventario autorizzato;
- fermarsi e chiedere una decisione umana se emerge un caso capace di cambiare la tassonomia o la
  struttura canonica approvata.

## 3. Schema dell'inventario

L'inventario dovrà contenere quattro matrici collegate.

### 3.1 Matrice delle sorgenti

Una riga per file oppure, quando tutti i file condividono natura, lettori e destinazione, una riga
per gruppo omogeneo. Ogni gruppo dovrà dichiarare esplicitamente il proprio pattern e il numero di
file coperti.

Colonne obbligatorie:

| Colonna | Contenuto |
|---|---|
| Sorgente attuale | Percorso o pattern relativo alla radice del repository |
| File coperti | Numero di file rappresentati dalla riga |
| Formato | Node YAML, configurazione YAML, Content Markdown, indice, archivio, fixture o altro |
| Stato | attivo, derivato, concorrente, legacy, archivio, backup, copia, fixture o escluso |
| Unità canonica | FlowPulse, Rails4Business, Impegno, GeneraImpresa, progetto o Professional Brand |
| Destinazione proposta | Percorso sotto `config/source_flowpulse/` oppure esclusione motivata |
| Lettori/scrittori | Identificatori collegati alla matrice dei lettori |
| Relazione | sorgente unica, duplicazione semantica, conflitto, fallback, estratto o sovrapposizione |
| Decisione | Regola confermata applicata alla riga |
| Note | Eccezioni, riferimenti relativi o verifiche richieste negli step successivi |

### 3.2 Matrice dei Node

Una riga per ciascuno dei 177 Node del catalogo generale, più una riga separata per ogni slug
presente soltanto negli estratti. Colonne obbligatorie:

- slug e `parent_slug`;
- `node_type`;
- ramo e unità canonica;
- presenza in `config/nodes.yml`;
- presenza negli estratti esistenti;
- campi presenti soltanto nel catalogo o soltanto nell'estratto;
- destinazione dell'estratto derivato;
- decisione o eccezione applicata.

Una tabella di riepilogo dovrà riconciliare il totale per ramo e destinazione. I 27
`removed_slugs` saranno registrati separatamente: non sono Node attivi e non devono entrare nel
conteggio dei 177.

### 3.3 Matrice dei lettori e scrittori

Una riga per ciascun lettore o scrittore individuato, con:

- file Ruby, task, vista o test;
- classe, modulo o metodo interessato;
- percorso sorgente letto o scritto;
- modalità di risoluzione: letterale, interpolata, glob, percorso relativo o fallback;
- famiglia di sorgenti coperta;
- test esistente associato, se presente;
- impatto previsto per lo step 05;
- eventuale percorso dinamico che richiede verifica manuale.

### 3.4 Registro delle sovrapposizioni e delle esclusioni

Una riga per ogni relazione non uno-a-uno, includendo almeno:

- i tre estratti Node divergenti;
- PosturaCorretta, Percorso Integrato, Radioestesia, Rails4Business e MarkPostura distribuiti tra
  più radici;
- i libri attivi rispetto alla radice legacy `books/`;
- Davide Cattaneo presente in registri con significati diversi;
- `prova` come residuo escluso;
- file `copy`, `backup`, `.bak`, `old-*`, fixture e archivi intenzionali.

Ogni riga dovrà distinguere chiaramente tra duplicazione byte-per-byte, duplicazione semantica,
versione divergente, archivio e residuo.

## 4. Ordine degli interventi

### Intervento 1 — Fissare lo snapshot iniziale

1. Registrare nell'inventario data, commit corrente e stato della working tree, senza modificarla.
2. Acquisire l'elenco ordinato di tutti i file sotto `config/data/`, includendo file nascosti e
   nomi con spazi.
3. Calcolare conteggi per radice, estensione e tipo preliminare.
4. Calcolare hash in sola lettura per distinguere copie identiche da sovrapposizioni semantiche.
5. Salvare nell'inventario i totali di riferimento attesi dall'analisi: 842 file complessivi, con
   551 Markdown, 287 YAML/YML e 4 altri file.

Se i conteggi correnti differiscono dall'analisi, non forzare i valori precedenti: registrare la
differenza, identificarne i file e usare lo snapshot corrente come base solo dopo aver verificato
che non cambi l'ambito dello step.

### Intervento 2 — Classificare il catalogo Node generale

1. Caricare `config/nodes.yml` con alias YAML abilitati.
2. Verificare la struttura per ambiente e identificare il blocco effettivamente condiviso.
3. Estrarre i 177 Node e i 27 `removed_slugs` senza riscrivere il YAML.
4. Ricostruire per ogni Node antenati, ramo diretto sotto `markpostura` e sottoalbero.
5. Assegnare unità canonica e destinazione dell'estratto applicando le decisioni dell'analisi.
6. Trattare `flowpulse/nodes.yml` come futuro catalogo completo canonico e tutti gli altri
   `nodes.yml` come estratti derivati.
7. Mantenere `brand-in-costruzione` nel perimetro strutturale di GeneraImpresa e classificare
   Radioestesia come Professional Brand.
8. Tenere distinti il progetto `igieneposturale` e il corso `igiene-posturale`.
9. Usare `insideadventure` come nome canonico; registrare `inside-adventure` soltanto come alias
   storico destinato a un futuro redirect, senza modificare route o configurazioni.

### Intervento 3 — Confrontare gli estratti Node

1. Caricare i tre `config/data/brands/*/nodes.yml`.
2. Confrontare per slug e per campo ogni record con `config/nodes.yml`.
3. Registrare separatamente campi uguali, mancanti, aggiunti e divergenti.
4. Applicare le decisioni già confermate:
   - conservare nel futuro catalogo completo i campi generali di navigazione e mappa;
   - conservare le descrizioni editoriali degli snapshot;
   - registrare le posizioni `cantachetipassa: 1`, `corpoecoscienza: 3` e
     `posturacorretta: 7`;
   - considerare omissibile il `view_type` predefinito;
   - escludere `prova` dagli estratti canonici senza eliminarlo ora.
5. Riportare integralmente nell'inventario la descrizione PosturaCorretta approvata, così che lo
   step di riordino non debba inferirla nuovamente.

### Intervento 4 — Classificare `config/data/brands/`

Procedere unità per unità, senza assumere che la cartella `brands/` identifichi sempre un
Professional Brand:

1. FlowPulse, Rails4Business, Impegno e GeneraImpresa come aree canoniche;
2. PosturaCorretta, Percorso Integrato, Cantachetipassa, Corpo e Coscienza, Svuotamente,
   Igieneposturale e Il Giardino del Corpo come progetti GeneraImpresa;
3. MarkPostura e Radioestesia come Professional Brand;
4. classificare separatamente `nodes.yml`, `contents/`, `books/`, `courses/`, `settings`,
   changelog, materiale development e file editoriali;
5. registrare indici e riferimenti relativi che dovranno essere aggiornati soltanto negli step
   successivi.

Ogni sottocartella non omogenea dovrà essere esplosa in righe distinte invece di ricevere una
destinazione unica per eredità dalla cartella padre.

### Intervento 5 — Classificare le radici esterne a `brands/`

Analizzare nell'ordine:

1. `config/data/flowpulse/`, `generaimpresa/`, `rails4b/` e `markpostura/`;
2. `posturacorretta/`, `percorso_integrato/` e `radioestesia/`;
3. `discovery/`, `performance/`, `sites/` e `contents_published_on.yml`;
4. `books/`;
5. `people/profiles.yml`, limitatamente ai dati pubblici e alle affiliazioni editoriali.

Applicare queste regole:

- distinguere sempre `contents/` da `settings/`;
- collocare le configurazioni specifiche dei siti nell'unità indicata da `site.node_slug` e le
  impostazioni tecniche trasversali in FlowPulse;
- assegnare `markpostura_it` al Professional Brand MarkPostura e `posturacorretta_it` al progetto
  PosturaCorretta;
- assegnare i libri `postura-corretta-in-un-mese` e `il-corpo-un-mondo-da-scoprire` a
  PosturaCorretta, mantenendo MarkPostura come autore;
- classificare `versions/` e `old_chapters_*` come archivi intenzionali;
- classificare copie, backup, `.bak`, `old-*`, `chapters copy/` e `test-hidden-book` fuori dalle
  sorgenti attive;
- proporre `flowpulse/profiles/index.yml` per i metadati pubblici condivisi, senza includere dati
  di account o autorizzazione;
- classificare Davide Cattaneo come profilo condiviso, insegnante PosturaCorretta e professionista
  di Percorso Integrato, non come Professional Brand;
- registrare la voce Davide in `generaimpresa/brands.yml` e l'uso di `igiene-posturale` come brand
  quali incoerenze delle sorgenti, senza correggerle in questo step.

### Intervento 6 — Individuare e associare i lettori

1. Cercare riferimenti letterali a `config/nodes.yml`, `config/data` e alle singole radici.
2. Cercare anche costruzioni dinamiche basate su `Rails.root`, `join`, interpolazioni, glob,
   `source_path`, slug di brand e fallback.
3. Ispezionare i servizi e task elencati nell'analisi e ampliare l'elenco soltanto con evidenze nel
   codice.
4. Associare ogni lettore alle righe della matrice delle sorgenti.
5. Distinguere lettori, scrittori, strumenti di esportazione e test.
6. Registrare per lo step 05 quali riferimenti potranno essere centralizzati e quali sono percorsi
   diretti distribuiti in controller, helper o viste.
7. Non modificare né eseguire in modalità di scrittura `NodeCatalogEntryWriter` o task che possono
   aggiornare file.

### Intervento 7 — Riconciliare duplicazioni, archivi ed esclusioni

1. Confrontare gli hash per individuare duplicati byte-per-byte.
2. Confrontare slug, id, titoli, `content_path`, `source_path` e destinazioni editoriali per
   individuare sovrapposizioni semantiche.
3. Registrare versioni divergenti senza scegliere quella “più recente” sulla sola base del nome o
   del timestamp.
4. Associare a ogni file escluso una motivazione e una sorgente precedente dalla quale resterà
   recuperabile.
5. Verificare che archivi intenzionali e backup informali non siano mescolati nella stessa
   categoria.

### Intervento 8 — Chiudere e verificare l'inventario

1. Riconciliare il numero di file coperti dalla matrice con lo snapshot iniziale.
2. Verificare che ogni riga abbia destinazione proposta oppure esclusione motivata.
3. Verificare che ogni sorgente attiva abbia almeno un lettore associato oppure la nota “nessun
   lettore individuato”.
4. Verificare che ogni decisione del §5 dell'analisi compaia nell'inventario.
5. Produrre riepiloghi per unità canonica, stato e destinazione.
6. Elencare eventuali nuove anomalie senza risolverle per supposizione.
7. Controllare che nessun file applicativo o sorgente sia cambiato.
8. Consegnare l'inventario alla verifica umana e fermarsi senza avviare lo step 03.

## 5. File da leggere durante l'implementazione

### Sorgenti principali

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
- `config/data/discovery/**`;
- `config/data/performance/**`;
- `config/data/sites/**`;
- `config/data/contents_published_on.yml`;
- `config/data/people/profiles.yml`.

### Lettori iniziali da verificare

- `app/services/node_catalog.rb`;
- `app/services/node_catalog_entry_writer.rb`;
- `app/services/metro_catalog_exporter.rb`;
- `app/services/metro_map_catalog.rb`;
- `app/services/brand_node_snapshot.rb`;
- `app/controllers/concerns/public_node_presentation.rb`;
- repository e cataloghi citati nei §2.5–2.6 dell'analisi;
- controller, helper e viste che costruiscono percorsi diretti;
- `lib/tasks/nodes.rake`, `contents.rake`, `youtube.rake` e task dei libri;
- test che fissano percorsi o caricano file da `config/data`.

L'elenco è un punto di partenza: la ricerca dei riferimenti può aggiungere lettori, ma non amplia
il censimento a database, ruoli o deploy.

## 6. Test e controlli

### 6.1 Integrità dei Node

- parsing YAML riuscito con alias abilitati;
- esattamente 177 slug Node attivi e univoci;
- esattamente 27 `removed_slugs`, separati dai Node attivi;
- tutti i `parent_slug` risolti oppure esplicitamente classificati come radice;
- conteggi per sottoalbero riconciliati con l'analisi;
- confronto campo per campo dei tre estratti completato;
- `prova` presente soltanto tra le esclusioni.

### 6.2 Copertura delle sorgenti

- totale delle righe espanse uguale al numero di file dello snapshot;
- nessun file classificato due volte, salvo relazioni dichiarate nel registro delle
  sovrapposizioni;
- nessun file senza tipo, stato, unità e destinazione/esclusione;
- conteggi per radice ed estensione riconciliati;
- hash duplicati, se presenti, elencati separatamente dalle duplicazioni semantiche.

### 6.3 Copertura dei lettori

- ogni riferimento letterale trovato associato a una sorgente;
- ricerca separata delle costruzioni dinamiche e dei fallback;
- scrittori distinti dai lettori;
- test esistenti collegati ai rispettivi lettori;
- percorsi non coperti dichiarati esplicitamente.

### 6.4 Conformità documentale

- Markdown strutturalmente valido e tabelle coerenti;
- nessun percorso assoluto dipendente dalla macchina nell'inventario;
- `git diff --check` senza errori;
- diff limitato a `inventario_classificazione_sorgenti.md` durante l'implementazione;
- nessuna modifica al piano YAML, all'analisi, alle sorgenti, al codice o ai test.

I test Rails completi non sono pertinenti perché lo step non cambia il comportamento
dell'applicazione. I test applicativi dei lettori saranno eseguiti nello step 05, dopo
l'adeguamento dei percorsi.

## 7. Rischi e mitigazioni

| Rischio | Mitigazione nel processo |
|---|---|
| Perdita di campi Node nel confronto | Confronto per slug e per campo; catalogo completo ed estratti mantenuti distinti |
| Gruppi troppo larghi | Raggruppare solo file con stessa natura, lettori e destinazione; esplodere le eccezioni |
| Lettori dinamici non trovati | Cercare `Rails.root`, `join`, glob, interpolazioni, slug e `source_path`, oltre ai literal |
| Falso duplicato | Distinguere hash identico, slug condiviso, contenuto divergente e fallback |
| Promozione di materiale storico | Stati separati per archivio, backup, copia, fixture, legacy ed escluso |
| Confusione tra persona e brand | Applicare la tassonomia profilo/Professional Brand/affiliazione confermata |
| Sconfinamento in ruoli o accessi | Limitare i profili a metadati pubblici editoriali; non ispezionare né classificare autorizzazioni |
| Nomi canonici incoerenti | Applicare esplicitamente `rails4business`, `percorso-integrato`, `insideadventure` e la distinzione `igieneposturale`/`igiene-posturale` |
| Inventario obsoleto durante il lavoro | Fissare snapshot iniziale e ripetere i conteggi finali; segnalare variazioni concorrenti |
| Modifica involontaria delle sorgenti | Controllare lo stato Git prima e dopo e usare soltanto comandi in lettura |

## 8. Condizioni di arresto

Interrompere l'implementazione e chiedere una decisione umana se:

- compare una nuova unità che non può essere classificata come area, progetto o Professional
  Brand con le regole approvate;
- una sorgente contiene dati privati o di autorizzazione necessari alla classificazione;
- una nuova ambiguità cambia la destinazione di un intero ramo o la tassonomia dei profili;
- i conteggi divergono in modo sostanziale perché sono intervenute modifiche concorrenti;
- completare l'inventario richiede modificare codice, sorgenti o piano;
- l'output non può essere reso verificabile in un solo inventario documentale.

Anomalie circoscritte che non cambiano struttura o ambito saranno invece registrate
nell'inventario come eccezioni da verificare negli step successivi.

## 9. Criteri di completamento

Lo step potrà essere presentato alla verifica umana soltanto quando:

1. tutti i Node attivi, i `removed_slugs` e gli estratti sono classificati;
2. tutti i file dello snapshot di `config/data/` sono coperti una sola volta dalla matrice o da
   un'esclusione motivata;
3. per ogni sorgente sono indicati tipo, stato, unità canonica e destinazione proposta;
4. lettori, scrittori e riferimenti dinamici individuati sono associati alle sorgenti;
5. duplicazioni, conflitti, fallback, archivi, copie, backup e fixture sono distinti;
6. tutte le decisioni confermate nell'analisi sono applicate senza nuove supposizioni;
7. i conteggi finali si riconciliano con il filesystem corrente;
8. l'unica modifica dello step è l'inventario documentale autorizzato;
9. nessuno spostamento, correzione applicativa o intervento fuori ambito è stato eseguito;
10. rischi residui e anomalie sono dichiarati e il lavoro è fermo in attesa della verifica umana.

