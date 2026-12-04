# Bootstrap e sincronizzazione con la produzione

## Descrizione e obiettivo

Progettare il flusso tra dati locali, database, deploy e produzione soltanto dopo
l'approvazione della struttura delle cartelle e della revisione di database, accessi
e ruoli.

Separare il bootstrap di un ambiente vuoto dalla sincronizzazione ordinaria. Definire
quali dati sono governati dai file, quali dal database e quali dipendono dall'ambiente;
specificare import, export, chiavi portabili, anteprima, transazioni, revisioni e
conflitti. L'assenza di un file non deve cancellare implicitamente record e una
modifica in produzione non deve essere sovrascritta senza confronto.

Rivedere `deploy:sync_catalogs` e l'hook post-deploy tenendo conto degli effetti su
Node, Content, Domain, linee, mappe, Skill e prodotti. Distinguere l'export editoriale
da un backup completo del database e dello storage.

Il progetto deve essere collaudato in ambienti controllati. Non autorizza dump,
reset, import, deploy o scritture in produzione, che richiedono ordini espliciti
secondo `docs_rails4b/protocollo.md`.
