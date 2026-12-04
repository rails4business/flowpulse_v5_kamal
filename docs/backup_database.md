# Dump dei database locale e di produzione

I dump PostgreSQL sono conservati nella repository privata dei dati:

- locale: `backup_docs_flowpulse_5/database_dumps/locale/`;
- produzione: `backup_docs_flowpulse_5/database_dumps/produzione/`.

Ogni comando verifica il dump con `pg_restore --list`, applica permessi `600`, aggiorna
`SHA256SUMS.txt` e tiene gli ultimi 8 dump della rispettiva area. La cartella radice può essere
sovrascritta con `FLOWPULSE_BACKUP_DIR`.

## Dump locale

```bash
bin/backup_local_db
```

Il comando usa gli stessi valori predefiniti di `config/database.yml` e accetta `DB_NAME`, `DB_HOST`,
`DB_PORT`, `DB_USERNAME` e `POSTGRES_PASSWORD`.

## Dump di produzione

Ogni lunedì alle 9:00 il Mac scarica un dump del database di produzione e tiene gli ultimi 8
(due mesi).

- Script: `bin/backup_production_db`. Automatizza la procedura fatta a mano il 29 ottobre 2026:
  `ssh` + `pg_dump` nel container `flowpulse_v_5-db`, verifica con `pg_restore --list`, permessi
  `600` e checksum aggiornato.
- Pianificazione: `config/launchd/net.flowpulse.backup-db.plist`.
- Log: `/tmp/flowpulse-backup-db.log`.

Se il Mac è in stop alle 9:00 il backup parte al risveglio; se è spento quel lunedì, salta alla
settimana dopo.

## Installazione

```bash
chmod +x bin/backup_production_db
bin/backup_production_db          # prova a mano: deve stampare "Backup salvato in ..."
cp config/launchd/net.flowpulse.backup-db.plist ~/Library/LaunchAgents/
launchctl load ~/Library/LaunchAgents/net.flowpulse.backup-db.plist
```

## Passare al backup giornaliero

Nel plist togliere la chiave `Weekday` (resta solo `Hour` e `Minute`), portare `KEEP` a 14 nello
script, poi:

```bash
launchctl unload ~/Library/LaunchAgents/net.flowpulse.backup-db.plist
cp config/launchd/net.flowpulse.backup-db.plist ~/Library/LaunchAgents/
launchctl load ~/Library/LaunchAgents/net.flowpulse.backup-db.plist
```

## Ripristino

```bash
createdb flowpulse_restore
pg_restore --no-owner --dbname=flowpulse_restore ../backup_docs_flowpulse_5/database_dumps/<ambiente>/<file>.dump
```

## Non compreso

I file caricati (volume `flowpulse_v_5_storage`, `/rails/storage`) non sono nel dump del database.
