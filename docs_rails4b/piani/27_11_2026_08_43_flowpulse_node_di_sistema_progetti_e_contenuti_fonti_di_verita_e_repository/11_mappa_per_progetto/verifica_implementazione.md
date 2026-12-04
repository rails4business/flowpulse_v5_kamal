# Verifica dell'implementazione — step 11_mappa_per_progetto

Data: 2026-12-04

## Risultato

Creato il nuovo formato versionato della mappa di PosturaCorretta nella fonte locale:

```text
database_content_node_resources/flowpulse/posturacorretta/map/
├── README.md
├── metro_map.yml
└── metro_lines.yml
```

`metro_map.yml` contiene:

- `schema_version: 1`;
- identità del progetto e hostname;
- titolo, stato e griglia della mappa;
- 117 placement indicizzati per slug stabile del Node.

`metro_lines.yml` contiene:

- `schema_version: 1`;
- identità del progetto e hostname;
- `removed_slugs`;
- una linea con 45 stazioni in ordine esplicito.

Il dominio è dichiarato una sola volta nel documento e non viene ripetuto dentro ogni linea.

## Confronti

Prima della generazione:

- 117 placement nel vecchio `nodes.yml` e 117 nel database: identici;
- 45 stazioni nel vecchio `metro_lines.yml` e 45 nel database: stesso ordine;
- titolo e stato nel vecchio `metro_maps.yml` e nel database: identici.

Dopo la generazione:

- nuovi placement e database: identici;
- nuova linea e database: identici;
- identità della nuova mappa e database: identica.

## Anomalia preesistente risolta

Il 2026-12-04 `config/nodes.yml` risulta diverso dal `nodes.yml` della fonte locale, il cui ultimo
allineamento risale al 2026-12-03 alle 15:20. Le differenze osservate sono:

- rimozione di `course_key` da `test-del-tuo-stato-di-salute` in `config/nodes.yml`;
- titolo `Lezione 2 · Hai bisogno di un percorso integrato?` in `config/nodes.yml`, mentre la fonte locale
  contiene `Lezione 2 · Introduzione al Percorso Integrato`.

Su decisione umana è stato mantenuto il titolo `Lezione 2 · Hai bisogno di un percorso integrato?`.
Il `course_key` è rimasto soltanto sulla lezione introduttiva: `HomeCourseCatalog` richiede infatti che un
corso riferisca un solo Node lezione e lo stesso valore su entrambe le lezioni sarebbe ambiguo.
Il `nodes.yml` canonico e `config/nodes.yml` risultano ora identici. Non è stato eseguito `dati:sync`.

## Confini rispettati

- nessun lettore modificato;
- nessuna modifica a `dati:sync`;
- nessuna modifica al database;
- nessuna rimozione di `map_placements` dal vecchio `nodes.yml`;
- vecchi `metro_maps.yml` e `metro_lines.yml` conservati;
- nessun commit, push o deploy;
- step 11B non avviato.
