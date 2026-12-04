# Verifica dell'implementazione — step 07_verifica_mappa_posturacorretta

Data: 2026-12-03

## Esito

Verificato il percorso bidirezionale sulla mappa `posturacorretta.org`:

1. `bin/rails dati:status` ha confermato lo stato iniziale allineato;
2. la fonte locale è stata modificata aggiungendo la nuova lezione e aggiornando corso, ordine della linea e griglia;
3. `bin/rails dati:sync` ha aggiornato `config/` e il database locale;
4. la mappa ha mostrato i dati sincronizzati;
5. la lezione `introduzione-al-percorso-integrato` è stata ritoccata dalla mappa;
6. `Salva e termina` ha scritto le coordinate nel database;
7. `Salva nella fonte locale` ha esportato database → `config/` e fonte locale.

## Controllo finale

`bin/rails dati:status`:

- ultimo allineamento: `03/12/2026 15:20 (mappa)`;
- modifiche non ancora salvate nella cartella: `no`;
- `nodes.yml`: uguale;
- `domains.yml`: uguale;
- `metro_lines.yml`: uguale;
- `metro_maps.yml`: uguale.

Controllo puntuale della stazione `introduzione-al-percorso-integrato`:

- database: `x 460.35`, `y -796.33`;
- fonte locale: `x 460.35`, `y -796.33`.

File, database e mappa risultano quindi allineati.

## Operazioni non eseguite

- nessun commit;
- nessun push;
- nessun deploy;
- nessun avvio dello step 08.
