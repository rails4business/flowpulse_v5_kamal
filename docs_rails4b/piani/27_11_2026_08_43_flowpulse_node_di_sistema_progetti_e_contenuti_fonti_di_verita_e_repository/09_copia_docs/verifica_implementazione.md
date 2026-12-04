# Verifica dell'implementazione — step 09_copia_docs

Data: 2026-12-03

## Letture runtime da `docs/`

La ricerca mirata in `app/` e `lib/` ha rilevato queste dipendenze:

- `PosturacorrettaController` legge due PDF da `docs/handouts/`;
- la landing CantaCheTiPassa legge `docs/private_prototypes/viste_html/casa_di_riposo_2066_fisarmonica.html`;
- `LandingController` legge `docs/private_prototypes/viste_html/inside-adventure.html`;
- `Admin::PrototypePagesController` espone i file sotto `docs/private_prototypes/`.

Di conseguenza `docs/` resta nel progetto: in questo step è stato copiato, non spostato né rimosso.

## Destinazione

```text
backup_docs_flowpulse_5/docs/
├── ...contenuto di flowpulse_v_5/docs/...
└── docs_rails4b/
    └── ...contenuto di flowpulse_v_5/docs_rails4b/...
```

La copia è stata eseguita senza `--delete`. Le versioni preesistenti sostituite sono state conservate in:

```text
backup_docs_flowpulse_5/backup_docs_pre_step09_2026-12-03/
```

## Controlli

- file in `docs/` sorgente: 1.091;
- file in destinazione, escluso `docs_rails4b/`: 1.096;
- differenza: 5 file esclusivi della vecchia copia, tutti conservati;
- file in `docs_rails4b/` sorgente dopo il verbale dello step: 110;
- file in `docs/docs_rails4b/` destinazione: 110;
- differenze residue per dimensione/data: 0 in entrambe le copie;
- i quattro file letti direttamente dalle pagine pubbliche risultano identici alla sorgente;
- 4 vecchie versioni sostituite sono conservate nella cartella di sicurezza.

File esclusivi preservati dalla vecchia copia:

- `piani_precedenti/27_11_2026_08_43_prima_del_2026-12-03.yml`;
- `piano_fonte_di_verita_locale.md`;
- `prompts/produzione_fonte_unica_prompt.md`;
- due file `.DS_Store` del vecchio backup.

## Operazioni non eseguite

- nessuna rimozione dal progetto;
- nessun commit;
- nessun push;
- nessun deploy;
- nessun avvio dello step 10.
