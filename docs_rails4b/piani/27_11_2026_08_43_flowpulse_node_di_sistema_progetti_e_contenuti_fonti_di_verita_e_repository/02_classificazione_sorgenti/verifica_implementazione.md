# Verifica dell'implementazione — step 02_classificazione_sorgenti

Piano: `28_11_2026_08_53_1_flowpulse_e_generaimpresa_struttura_canonica_di_node_content_progetti_e_ammini.yml`

Step: **02_classificazione_sorgenti — Classificare i Node e Content locali esistenti**

Data: 2 dicembre 2026

## 1. Obiettivo verificato

Classificare `config/nodes.yml` e le aree pertinenti di `config/data`, indicando lettori,
duplicazioni, destinazione proposta e casi ambigui, senza spostare file e senza estendere il
censimento a database, ruoli o deploy.

## 2. Processo atteso

Secondo `processo_di_implementazione_dello_step.md` l'unico output è
`inventario_classificazione_sorgenti.md`, con quattro matrici collegate:

1. matrice delle sorgenti (colonne: sorgente, file coperti, formato, stato, unità canonica,
   destinazione, lettori/scrittori, relazione, decisione, note);
2. matrice dei Node (177 Node più una riga per ogni slug presente solo negli estratti, con ramo,
   unità, presenza negli estratti, campi divergenti, destinazione e decisione);
3. matrice dei lettori e scrittori (con modalità di risoluzione e test associato);
4. registro delle sovrapposizioni e delle esclusioni.

Controlli richiesti: integrità dei Node, copertura completa degli 842 file, copertura dei lettori,
conformità Markdown e `git diff --check`.

## 3. Modifiche trovate

| Area | Esito |
|---|---|
| `02_classificazione_sorgenti/inventario_classificazione_sorgenti.md` | creato (516 righe) |
| `config/nodes.yml` | non modificato durante lo step (ultima modifica 27/11, precedente e dell'utente) |
| `config/data/**`, `app/`, `lib/`, `test/` | nessun file modificato dopo l'approvazione del processo |
| `config/source_flowpulse/` | non creata |
| piano YAML | non modificato dall'implementazione |

Il perimetro dello step è rispettato.

## 4. Test eseguiti

Controlli in sola lettura, con uno script Ruby esterno al repository:

1. caricamento di `config/nodes.yml` con alias, confronto fra ambienti, conteggi, parent e rami;
2. confronto campo per campo dei tre `config/data/brands/*/nodes.yml` con il catalogo generale;
3. censimento di tutti i file sotto `config/data/` (inclusi file nascosti e nomi con spazi), per
   radice, estensione e sottocartella;
4. hash SHA-256 di tutti i file per i duplicati byte-per-byte;
5. ricerca dei nomi di copie e backup (`copy`, `backup`, `.bak`, `old-`, `old_`);
6. conteggio dei file sotto `app/` e `lib/` (`.rb`, `.erb`, `.rake`) e sotto `test/` che
   referenziano `config/data` o `config/nodes.yml`;
7. `git diff --no-index --check` e controllo strutturale delle tabelle dell'inventario.

I test Rails (`node_catalog_test.rb`, `brand_node_snapshot_test.rb`) non sono stati eseguiti:
l'esecuzione è stata interrotta dall'utente. Il processo li considera comunque non pertinenti a
questo step e li rinvia allo step 05.

## 5. Risultati

Confermati:

- 4 ambienti YAML (`default`, `development`, `test`, `production`) con gli stessi Node;
- 177 Node attivi e univoci, 2 `professional` e 175 `project`, nessun parent mancante;
- 27 `removed_slugs`, nessuno tra i Node attivi;
- conteggi per ramo identici all'inventario (inclusa la riga della radice, che mancava
  nell'analisi);
- differenze dei tre estratti corrette per i campi presenti da una sola parte; `prova` è l'unico
  slug presente solo negli estratti;
- 842 file, con totali per radice e per unità di `brands/` corretti; `books/` riconciliato a 242;
- 84 coppie di file identici, tutte in `books/`, 6 delle quali fra `chapters/` e `chapters copy/`.

## 6. Scostamenti o problemi

### Errori

1. **Copie classificate come attive.** Sei file con `copy` nel nome non sono riconosciuti e
   ricadono in gruppi dichiarati attivi:
   - `config/data/posturacorretta/guide/01_primo_mese/00_ultima_sconfitta copy.md`;
   - `config/data/posturacorretta/guide/01_primo_mese/01_errori copy.md`;
   - `config/data/brands/posturacorretta/courses/inizia-con-posturacorretta/chapters/benefici-postura-corretta copy.md`;
   - `config/data/brands/posturacorretta/courses/inizia-con-posturacorretta/chapters/benefici-postura-corretta copy 2.md`;
   - `config/data/brands/posturacorretta/courses/inizia-con-posturacorretta/chapters/benefici-postura-corretta copy 3.md`;
   - `config/data/brands/posturacorretta/courses/inizia-con-posturacorretta/chapters/incontro-salute-metodiche copy.md`.

   L'inventario dichiara come uniche copie fuori da `books/` `home_old_backup.yml` e
   `taxonomies copy.yml`.
2. **Tabella dei Node non valida.** La riga 305 inizia con `+| Slug | …`: l'Appendice A non viene
   resa come tabella Markdown.
3. **`git diff --check` fallisce.** C'è una riga vuota in più alla fine del file (riga 516).
4. **"Altri file" descritti in modo inesatto.** I 4 file sono 2 `.bak`, 1 `.DS_Store` e 1
   `.gitkeep` (`markpostura/contenuti/articoli/.gitkeep`); il `.gitkeep` non è classificato.

### Differenze rispetto al processo

5. **Matrice dei Node incompleta.** Mancano le colonne ramo, unità canonica, campi presenti da una
   sola parte e decisione; `prova` non ha una riga propria nella matrice (compare solo
   nell'Appendice B).
6. **Matrice delle sorgenti incompleta.** Le tabelle di dettaglio (§2.3–2.6) non hanno per ogni
   riga Lettori, Decisione e Note; `markpostura/`, `rails4b/`, `flowpulse/` e le altre radici
   piccole non sono suddivise in righe di dettaglio.
7. **Matrice dei lettori incompleta.** Manca il test associato a ciascun lettore (solo la riga
   generica L35); L30 ripete lettori già presenti in L16 e L17.
8. **Ricerca dei lettori non riproducibile.** L'inventario dichiara 64 file in `app/` e `lib/`
   senza indicare il pattern usato; la verifica ottiene 58 file per il solo `config/data` e 65 con
   un pattern più ampio. Il valore di `test/` (14) coincide.
9. **Posizione di `corpoecoscienza` non segnalata.** L'estratto attuale ha `position: 1`, la
   decisione confermata è 3; la differenza è segnalata soltanto per PosturaCorretta (2 contro 7).
10. **Contraddizione con l'analisi non dichiarata.** L'analisi (§6) afferma che non ci sono file
    identici; l'inventario ne trova 84 coppie. Il dato corretto è quello dell'inventario, ma va
    dichiarato come nuova anomalia.

### Note minori

- `brands/posturacorretta/brain_experiences/` e `process_chains/` sono cartelle vuote non citate;
  non incidono sui conteggi.

## 7. Lavoro residuo

1. Correggere l'inventario per i punti 1–10, senza rifare lo step e senza toccare sorgenti o
   codice.
2. **Nuova anomalia segnalata dall'utente: radice dell'albero Node.** In `config/nodes.yml` la
   radice è `markpostura` (`node_type: professional`) e `flowpulse` è un suo figlio diretto,
   insieme a `rails4business`, `impegno`, `generaimpresa`, ai progetti e a `risorse-markpostura`.
   Secondo l'utente la radice deve essere `flowpulse`. L'inventario ha riprodotto la gerarchia
   esistente: per questo `markpostura` risulta radice ed è assegnato solo al catalogo completo,
   mentre il suo Professional Brand riceve soltanto `risorse-markpostura` e
   `articoli-markpostura`. L'albero corretto e lo step in cui modificarlo sono ancora da decidere;
   la decisione può cambiare le destinazioni degli estratti del §3.2 e dell'Appendice A.

## 8. Esito consigliato

**Non approvare per ora.** Il perimetro è rispettato e i conteggi principali sono corretti, ma le
sei copie classificate come attive, la tabella dei Node non valida e le colonne mancanti non
soddisfano i criteri di completamento del processo (§9, punti 2, 3 e 5). Serve una correzione
dell'inventario, non un nuovo progetto. La radice `flowpulse` va decisa prima di approvare le
destinazioni degli estratti Node.
