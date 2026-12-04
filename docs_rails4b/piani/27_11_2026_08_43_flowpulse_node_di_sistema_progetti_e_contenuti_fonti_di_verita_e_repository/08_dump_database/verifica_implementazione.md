# Verifica dell'implementazione — step 08_dump_database

Data: 2026-12-03

## Struttura creata

Nella repository privata `backup_docs_flowpulse_5`:

```text
database_dumps/
├── README.md
├── locale/
│   ├── SHA256SUMS.txt
│   ├── flowpulse_v_5_development-2026-11-23.dump
│   └── flowpulse_v_5_development-2026-12-03_15-40-22.dump
└── produzione/
    └── .gitkeep
```

Il dump storico del 2026-11-23 è stato spostato dalla vecchia cartella `docs/backup/2026-11-23/`.
Le due copie preesistenti erano identiche (SHA-256
`2f4c72e43a35840f84fae62715d642f2ff83c2aa3d3435bb0de8b6c8ec86462e`) e sono state consolidate
in un solo file. Gli altri file del backup storico non sono stati modificati.

## Comandi

- `bin/backup_local_db`: crea e verifica un dump del database locale in `database_dumps/locale/`;
- `bin/backup_production_db`: scarica e verifica il dump di produzione in `database_dumps/produzione/`.

Entrambi:

- usano il formato custom PostgreSQL;
- verificano il risultato con `pg_restore --list`;
- applicano permessi `600`;
- aggiornano `SHA256SUMS.txt`;
- mantengono gli ultimi 8 dump, configurabili con `FLOWPULSE_BACKUP_KEEP`;
- accettano una radice alternativa tramite `FLOWPULSE_BACKUP_DIR`.

La documentazione è stata aggiornata in `docs/backup_database.md`.

## Verifiche

- sintassi Bash valida per entrambi gli script;
- `bin/backup_local_db` eseguito con successo;
- nuovo dump locale: 420 KB;
- dump storico e nuovo dump leggibili con `pg_restore --list`;
- `shasum -a 256 -c SHA256SUMS.txt`: entrambi `OK`;
- vecchie collocazioni del dump: assenti.

Il comando di produzione non è stato eseguito: nessuna connessione SSH o lettura del database di produzione è
stata effettuata in questo step.

## Operazioni non eseguite

- nessun commit;
- nessun push;
- nessun deploy;
- nessun avvio dello step 09.
