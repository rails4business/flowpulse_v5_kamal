# Struttura canonica delle sorgenti Node e Content — proposta

Piano: `docs_rails4b/piani/28_11_2026_08_53_1_flowpulse_e_generaimpresa_struttura_canonica_di_node_content_progetti_e_ammini.yml`
Step: `01_struttura_cartelle`
Stato: **revisione 4, in attesa di verifica umana prima degli spostamenti**.

Questa proposta definisce soltanto la collocazione locale di Node YAML, Content Markdown e
configurazioni. Non sposta sorgenti, non cambia lettori e non decide proprietà, responsabilità,
Profile, BrandAccess, ruoli, database o sincronizzazione con la produzione.

## 1. Decisioni

| Tema | Decisione |
|------|-----------|
| Radice | `config/source_flowpulse/` |
| Aree principali | `flowpulse/`, `rails4business/`, `impegno/`, `generaimpresa/` |
| Lingua strutturale | Inglese |
| Struttura di ogni unità | `nodes.yml`, `contents/`, `settings/` |
| Progetti GeneraImpresa | `generaimpresa/projects/<project-slug>/` |
| Idee Rails4Business | `rails4business/ideas/<project-slug>/` |
| Fonte Node | `flowpulse/nodes.yml` è la sorgente canonica locale completa |
| Node delle unità | Estratti derivati dalla sorgente completa, non fonti autonome |
| Identità del percorso | Area e slug stabile; mai username, ruolo, dominio o stato |
| Gerarchia Node | Espressa nei dati, per esempio con `parent_slug`, non nelle cartelle |

Un progetto GeneraImpresa conserva lo stesso percorso quando cambiano responsabile, dominio,
stato o accessi. Un'idea resta in Rails4Business fino alla presa in carico; in quel momento passa
una sola volta in `generaimpresa/projects/`.

## 2. Albero canonico

```text
config/source_flowpulse/
├── flowpulse/
│   ├── nodes.yml                     # catalogo completo, sorgente canonica locale
│   ├── contents/
│   │   ├── changelog/
│   │   └── development/
│   └── settings/                     # configurazioni trasversali di piattaforma
│
├── rails4business/
│   ├── nodes.yml                     # estratto dell'area
│   ├── contents/
│   ├── settings/
│   └── ideas/
│       └── <project-slug>/
│           ├── nodes.yml             # estratto dell'idea
│           ├── contents/
│           └── settings/
│
├── impegno/
│   ├── nodes.yml                     # estratto dell'area
│   ├── contents/
│   └── settings/
│
└── generaimpresa/
    ├── nodes.yml                     # estratto dell'area
    ├── contents/
    ├── settings/
    └── projects/
        └── <project-slug>/
            ├── nodes.yml             # estratto del progetto
            ├── contents/
            └── settings/
```

Esempi di percorsi possibili, da classificare puntualmente nello step 02:

```text
config/source_flowpulse/generaimpresa/projects/posturacorretta/
config/source_flowpulse/generaimpresa/projects/radioestesia/
config/source_flowpulse/generaimpresa/projects/svuotamente/
config/source_flowpulse/generaimpresa/projects/insideadventure/
```

La presenza o l'assenza di un dominio non cambia questi percorsi e non determina proprietà.

## 3. Regola di appartenenza

Ogni sorgente deve avere una sola collocazione canonica:

1. dati trasversali della piattaforma → `flowpulse/`;
2. dati propri di Rails4Business → `rails4business/`;
3. idea non ancora presa in carico → `rails4business/ideas/<project-slug>/`;
4. dati propri di Impegno → `impegno/`;
5. dati generali di GeneraImpresa → `generaimpresa/`;
6. progetto preso in carico da GeneraImpresa → `generaimpresa/projects/<project-slug>/`.

Se una sorgente non è classificabile con queste regole, viene dichiarata ambigua nello step 02 e
non viene collocata per supposizione.

## 4. Collocazione dei tipi di sorgente

### Node YAML

- `config/source_flowpulse/flowpulse/nodes.yml` contiene tutti i Node ed è la sorgente canonica
  locale modificabile.
- I file `nodes.yml` di area, idea e progetto contengono soltanto i Node pertinenti e sono estratti
  derivati.
- Gli estratti non vengono modificati autonomamente e non possono prevalere sul catalogo completo.
- Generazione e controllo automatico degli estratti saranno definiti nello step 05.

### Content Markdown

- I contenuti di un'unità stanno nella sua cartella `contents/`.
- Le sottocartelle descrivono il tipo di contenuto, per esempio `changelog/`, `articles/`,
  `development/` e `courses/`.
- La struttura esistente dei corsi può restare `courses/<course-slug>/course.yml` più
  `chapters/*.md`.
- I metadati che collegano un contenuto a un Node restano nel front matter Markdown.

### Configurazioni

- Le configurazioni appartenenti a una singola unità stanno nella sua cartella `settings/`.
- Esempi: `editorial.yml`, `site.yml`, `catalog.yml`, `price_list.yml`.
- Le configurazioni trasversali stanno in `flowpulse/settings/`.
- Credenziali, BrandAccess, RoleAssignment e altri dati di autorizzazione non appartengono a
  questo albero.

## 5. Convenzioni dei nomi

- I nomi strutturali sono in inglese: `nodes.yml`, `contents/`, `settings/`, `projects/`, `ideas/`.
- La cartella di un progetto o di un'idea coincide con lo slug stabile del relativo Node.
- Gli slug usano lettere minuscole, numeri e trattini.
- Username, codici di ruolo, domini e stati non vengono usati nei percorsi.
- La cartella non replica l'albero dei Node: le relazioni gerarchiche restano nei campi YAML.

## 6. Esempi minimi

### Catalogo Node completo

`config/source_flowpulse/flowpulse/nodes.yml`:

```yaml
version: 1
scope: all
nodes:
  markpostura:
    title: MarkPostura
    node_type: professional
    owner_username: markpostura
  flowpulse:
    title: FlowPulse
    node_type: project
    parent_slug: markpostura
  generaimpresa:
    title: GeneraImpresa
    node_type: project
    parent_slug: markpostura
  radioestesia:
    title: Radioestesia e Benessere
    node_type: professional
    parent_slug: generaimpresa
    owner_username: elisa_corubolo
    status: draft
```

`owner_username` è un attributo importabile, non un criterio di collocazione o una regola di
autorizzazione.

### Estratto di un progetto GeneraImpresa

`config/source_flowpulse/generaimpresa/projects/radioestesia/nodes.yml`:

```yaml
version: 1
scope: radioestesia
derived_from: flowpulse/nodes.yml
nodes:
  radioestesia:
    title: Radioestesia e Benessere
    node_type: professional
    parent_slug: generaimpresa
    owner_username: elisa_corubolo
    status: draft
```

Il progetto resta in questa cartella anche se ottiene un dominio o cambia responsabile.

### Estratto di un'idea Rails4Business

`config/source_flowpulse/rails4business/ideas/esempio-idea/nodes.yml`:

```yaml
version: 1
scope: esempio-idea
derived_from: flowpulse/nodes.yml
nodes:
  esempio-idea:
    title: Esempio idea
    node_type: project
    parent_slug: rails4business
    status: draft
```

Quando viene presa in carico da GeneraImpresa, l'unità passa una sola volta a
`generaimpresa/projects/esempio-idea/`; i successivi cambi di stato non ne modificano il percorso.

### Content Markdown

`config/source_flowpulse/generaimpresa/projects/radioestesia/contents/changelog/2026-12-02-avvio.md`:

```markdown
---
title: Avvio del progetto
date: 2026-12-02
node_slug: radioestesia
---

Prima voce del progetto.
```

### Configurazione

`config/source_flowpulse/generaimpresa/projects/radioestesia/settings/site.yml`:

```yaml
version: 1
project_slug: radioestesia
site:
  published: false
```

## 7. Coesistenza e passaggi successivi

`config/source_flowpulse/` coesiste temporaneamente con `config/nodes.yml` e `config/data/`.
Questo step non crea l'albero fisico e non sposta o elimina sorgenti.

- Lo step 02 classifica le sorgenti esistenti e segnala i casi ambigui.
- Gli step 03–04 eseguono gli spostamenti approvati, preservando le sorgenti precedenti.
- Lo step 05 adegua i lettori e implementa produzione e verifica degli estratti Node.
- Nessuna sorgente precedente viene cancellata senza un ordine esplicito.

Prima degli spostamenti, questa struttura e i suoi esempi minimi richiedono la verifica umana
prevista dal piano.
