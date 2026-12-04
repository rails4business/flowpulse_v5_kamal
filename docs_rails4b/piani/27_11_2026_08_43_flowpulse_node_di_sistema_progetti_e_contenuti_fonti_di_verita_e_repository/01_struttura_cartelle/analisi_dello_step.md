# Analisi dello step 01_struttura_cartelle

Piano: `28_11_2026_08_53_1_flowpulse_e_generaimpresa_struttura_canonica_di_node_content_progetti_e_ammini.yml`
Step: **01_struttura_cartelle — Definire la struttura canonica delle cartelle**
Data: 2 dicembre 2026

## 1. Obiettivo e perimetro

Proporre l'albero locale per FlowPulse, GeneraImpresa, Rails4Business, Impegno e i progetti,
stabilendo dove collocare Node YAML, Content Markdown e configurazioni.

Il risultato verificabile dello step è una struttura documentata, con esempi minimi, sottoposta
all'approvazione umana prima di qualsiasi spostamento. Gli spostamenti appartengono agli step
03–04; l'adeguamento dei lettori appartiene allo step 05.

Questo step non decide né modifica proprietà, responsabilità, Profile, BrandAccess, ruoli,
autenticazione, database, deploy o produzione. In particolare, dominio e responsabile sono
attributi modificabili e non devono determinare il percorso locale delle sorgenti.

## 2. Stato attuale

### 2.1 Sorgenti nell'applicazione

- **`config/nodes.yml`**: 177 Node in un unico file (2 `professional`, 175 `project`). La radice
  è `markpostura`; figli diretti sono `flowpulse`, `rails4business`, `generaimpresa`,
  `posturacorretta`, `percorso-integrato`, `impegno`, `igieneposturale`, `corpoecoscienza`,
  `ilgiardinodelcorpo` e `cantachetipassa`. Sotto `generaimpresa` stanno `ho-un-progetto`,
  `svuotamente`, `insideadventure` e `brand-in-costruzione` → `radioestesia` (`professional`).
- **`config/data/brands/<brand>/nodes.yml`**: Node per brand già presenti per posturacorretta,
  corpoecoscienza e cantachetipassa (formato `version`/`brand`/`nodes`), letti da
  `BrandNodeSnapshot`.
- **`config/data/brands/<brand>/`**: Content Markdown (`changelog/`, `development/`, `contents/`,
  `courses/`) e configurazioni (`editorial.yml`, `site.yml`, `scheda_esempio.yml`) mescolati.
- **`config/data/<area>/`** fuori da `brands/`: `flowpulse/`, `generaimpresa/`, `posturacorretta/`,
  `markpostura/`, `percorso_integrato/`, `radioestesia/`, `rails4b/`, `books/`, `people/`,
  `discovery/`, `performance/`, `sites/`.
- Lo stesso soggetto vive quindi in più radici (es. PosturaCorretta in `config/nodes.yml`,
  `config/data/brands/posturacorretta/` e `config/data/posturacorretta/`).
- I cataloghi dei domini non comprendono tutti i progetti esistenti. Questo dato serve al
  censimento, ma non è un criterio per decidere la cartella di un progetto.

Il censimento puntuale di sorgenti, lettori, duplicazioni e casi ambigui appartiene allo step 02.

### 2.2 Documenti già disponibili

La proposta corrente è in `docs/struttura_canonica_node_content.md` (revisione 3). Contiene già
un albero ed esempi minimi, ma deve essere corretta perché usa il responsabile e la presenza di un
dominio come criteri di collocazione.

Il documento `docs/architettura_imprenditori_profili_brand.md` stabilisce invece che:

- un progetto o un profilo professionale può esistere senza dominio;
- il dominio è una porta di pubblicazione, non una prova di proprietà;
- il responsabile corrente di un Node è trasferibile;
- Profile, BrandAccess e RoleAssignment hanno responsabilità distinte e non sono una tassonomia
  per le cartelle locali.

Queste decisioni architetturali impongono che il percorso di una sorgente resti stabile quando
cambiano dominio, stato, responsabile o accessi.

## 3. Decisioni confermate

| Tema | Decisione |
|------|-----------|
| Radice | La proposta usa `config/source_flowpulse/`, in coesistenza temporanea con le sorgenti attuali |
| Aree principali | `flowpulse/`, `generaimpresa/`, `rails4business/`, `impegno/` |
| Struttura di un'unità | `nodes.yml` + `contents/` + `settings/` |
| Separazione dei tipi | Node in YAML, Content in Markdown, altre configurazioni in `settings/` |
| Gerarchia Node | Resta espressa dai dati (`parent_slug`), non dalla profondità delle cartelle |
| Stabilità del percorso | Dominio, responsabile, ruolo, accessi e stato non determinano il percorso |
| Nomi di persona | Non vengono usati come contenitori canonici dei progetti |
| Lingua strutturale | Inglese: `nodes.yml`, `contents/`, `settings/`, `projects/`, `ideas/` |
| Progetti GeneraImpresa | Collocazione stabile in `generaimpresa/projects/<project-slug>/` |
| Fonte Node | `flowpulse/nodes.yml` è la sorgente canonica locale completa; gli altri `nodes.yml` sono estratti derivati |
| Passaggio delle idee | Un'idea resta in `rails4business/ideas/` fino alla presa in carico, poi passa una sola volta in `generaimpresa/projects/` |
| Sorgenti precedenti | Restano recuperabili durante la migrazione; nessuna cancellazione in questo step |

## 4. Correzione necessaria alla revisione 3

La forma:

```text
generaimpresa/profiles/<username>/<brand>/
```

non è adatta come struttura canonica. Codifica nel filesystem una responsabilità che può cambiare
e assimila impropriamente progetto, brand, dominio e proprietà. Un cambio di responsabile
obbligherebbe a spostare Node, Content e configurazioni senza che il progetto sia cambiato.

Anche la separazione fra:

```text
generaimpresa/new_projects/<slug>/
generaimpresa/profiles/<username>/<brand>/
```

è instabile: ottenere un dominio o cambiare fase non deve richiedere lo spostamento dell'intera
sorgente.

La correzione proposta è usare una sola collocazione stabile:

```text
generaimpresa/projects/<project-slug>/
```

Il responsabile, l'eventuale dominio e lo stato del progetto restano attributi dei dati
applicativi. Se durante la transizione sono riportati anche in YAML, hanno valore descrittivo o di
importazione, non trasformano il percorso in fonte di proprietà o autorizzazione.

## 5. Albero locale corretto da riportare nella proposta

```text
config/source_flowpulse/
├── flowpulse/
│   ├── nodes.yml
│   ├── contents/
│   └── settings/
│
├── rails4business/
│   ├── nodes.yml
│   ├── contents/
│   ├── settings/
│   └── ideas/
│       └── <project-slug>/
│           ├── nodes.yml
│           ├── contents/
│           └── settings/
│
├── impegno/
│   ├── nodes.yml
│   ├── contents/
│   └── settings/
│
└── generaimpresa/
    ├── nodes.yml
    ├── contents/
    ├── settings/
    └── projects/
        └── <project-slug>/
            ├── nodes.yml
            ├── contents/
            └── settings/
```

Esempi di collocazione, da confermare nel censimento dello step 02:

```text
generaimpresa/projects/svuotamente/
generaimpresa/projects/insideadventure/
generaimpresa/projects/radioestesia/
generaimpresa/projects/posturacorretta/
```

Gli esempi non costituiscono ancora la classificazione completa delle sorgenti esistenti.
Servono a dimostrare che progetti con e senza dominio, o con responsabili diversi, possono usare
la stessa regola strutturale.

## 6. Regola di appartenenza proposta

Ogni sorgente appartiene a un'area stabile della piattaforma o a un progetto identificato dal
proprio slug:

1. **FlowPulse generale** → `flowpulse/`;
2. **Rails4Business** → `rails4business/`;
3. **idea non ancora presa in carico** → `rails4business/ideas/<project-slug>/`;
4. **GeneraImpresa generale** → `generaimpresa/`;
5. **progetto GeneraImpresa** → `generaimpresa/projects/<project-slug>/`;
6. **Impegno** → `impegno/`.

La presa in carico di un'idea può comportare il passaggio da `rails4business/ideas/` a
`generaimpresa/projects/`, perché cambia l'area organizzativa della sorgente. Dopo questo
passaggio, dominio, responsabile e stato non causano ulteriori spostamenti.

Un dato non classificabile con questa regola va segnalato nello step 02, non collocato a caso.

## 7. Node YAML e fonte canonica locale

La revisione 3 chiama `flowpulse/nodes.yml` sia “backup generale” sia fonte modificabile. I due
concetti vanno separati.

La proposta da sottoporre ad approvazione è:

- `flowpulse/nodes.yml` è il **catalogo completo e sorgente canonica locale** dei Node;
- i `nodes.yml` delle singole aree e dei progetti contengono viste o estratti del catalogo
  completo;
- gli estratti non costituiscono una seconda fonte indipendente;
- generazione, aggiornamento e controllo delle differenze degli estratti saranno implementati
  nello step 05, dopo il censimento dello step 02.

Finché lo step 05 non è concluso, le nuove sorgenti e quelle correnti coesistono e nessun lettore
viene cambiato implicitamente.

## 8. Convenzioni proposte

- Unità strutturali in inglese: `nodes.yml`, `contents/`, `settings/`, `projects/`, `ideas/`.
- Nome della cartella di progetto o idea uguale allo slug stabile del Node.
- Slug in minuscolo e con trattini; username e nomi di ruolo non entrano nei percorsi dei progetti.
- Le sottocartelle di `contents/` possono esprimere il tipo di contenuto (`courses/`,
  `changelog/`, `articles/`), conservando dove necessario strutture esistenti come
  `course.yml` + `chapters/`.
- `settings/` contiene configurazioni dell'unità che non sono Node né Content; non contiene
  credenziali, accessi o assegnazioni di ruolo.

## 9. Decisioni finali confermate dall'utente

Il 2 dicembre 2026 l'utente ha confermato tutti i punti che restavano aperti:

1. **Lingua strutturale:** inglese per cartelle e file strutturali.
2. **Collocazione stabile dei progetti:** `generaimpresa/projects/<project-slug>/`,
   indipendentemente da dominio e responsabile.
3. **Fonte Node:** `flowpulse/nodes.yml` è la sorgente canonica locale completa; i file per
   area/progetto sono estratti derivati e non fonti modificabili autonomamente.
4. **Confine Rails4Business/GeneraImpresa:** un'idea rimane in `rails4business/ideas/` fino alla
   presa in carico come progetto GeneraImpresa; da quel momento passa una sola volta in
   `generaimpresa/projects/`.

Non restano dubbi bloccanti per aggiornare la proposta documentale dello step. La revisione e
l'approvazione umana di `docs/struttura_canonica_node_content.md` restano comunque necessarie
prima di qualsiasi spostamento.

Non è necessario decidere in questo step:

- chi sia proprietario o responsabile di ciascun progetto;
- come rappresentare progetti condivisi o più responsabili;
- quali domini appartengano a ciascun progetto;
- come cambino Profile, BrandAccess, ruoli o database;
- la classificazione completa di `books/`, `people/`, `discovery/`, `performance/` e `sites/`;
- l'implementazione del task che produce gli estratti Node.

Questi temi appartengono agli step successivi o agli altri piani della roadmap.

## 10. File coinvolti

**In questo step, solo documentazione:**

- `docs/struttura_canonica_node_content.md`: proposta da correggere in una successiva attività
  autorizzata, applicando le decisioni della sezione 9;
- questo documento di analisi.

**Non toccati in questo step:**

- `config/nodes.yml` e `config/data/`;
- servizi, task e test che leggono le sorgenti attuali;
- piano YAML;
- database, autenticazione, accessi, ruoli, deploy e produzione.

L'elenco completo dei lettori verrà verificato nello step 02; non è una decisione architetturale
dello step corrente.

## 11. Rischi e contromisure

1. **Doppia fonte dei Node.** Si evita dichiarando i file per area/progetto come estratti della
   sorgente completa; il controllo automatico viene rinviato esplicitamente allo step 05.
2. **Responsabilità codificata nel percorso.** Si evita usando `projects/<slug>/` e tenendo la
   persona responsabile nei dati applicativi.
3. **Dominio usato come classificazione.** Si evita perché un progetto conserva la stessa cartella
   con o senza dominio.
4. **Sconfinamento su accessi e ruoli.** Le sorgenti locali possono contenere riferimenti, ma non
   determinano autorizzazioni.
5. **Nomi incoerenti.** La convenzione sugli slug va approvata e applicata durante gli spostamenti,
   non anticipata in questo step.
6. **Perdita delle sorgenti precedenti.** `config/nodes.yml` e `config/data/` restano disponibili
   durante la coesistenza e non vengono cancellati senza ordine esplicito.

## 12. Verifiche attese

Lo step è documentale e non richiede nuovi test automatici. Prima dell'approvazione umana vanno
eseguite queste verifiche:

- ogni decisione della sezione 9 ha una risposta esplicita: verifica soddisfatta;
- l'albero e gli esempi usano sempre la stessa convenzione;
- nessun percorso dipende da username, ruolo, dominio o stato del progetto;
- gli esempi YAML sono sintatticamente validi e distinguono catalogo completo ed estratti;
- ogni Node di primo livello attuale ha una collocazione prevista oppure è dichiarato come caso da
  classificare nello step 02;
- `config/nodes.yml`, `config/data/`, codice e piano YAML non risultano modificati dallo step.

## 13. Modalità consigliata

**Revisione documentale breve, seguita da verifica umana.**

Lo step non è troppo grande e non richiede un nuovo progetto. Le quattro decisioni necessarie
sono state confermate. Con un successivo ordine esplicito si potranno aggiornare albero ed esempi
minimi in `docs/struttura_canonica_node_content.md`, senza spostare file e senza anticipare
classificazione, lettori, database o accessi.
