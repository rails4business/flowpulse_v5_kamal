# Revisione di autenticazione, BrandAccess, ruoli e perimetri Node

## Descrizione e obiettivo

Rivedere, dopo l'approvazione della struttura locale di Node e Content, il modo in
cui FlowPulse e GeneraImpresa autenticano le persone e delimitano gli accessi ai
Brand e ai relativi Node.

Verificare il rapporto tra User, Profile, Session, PlatformCredential,
BrandCredential, BrandAccess, BrandAccessGrant, RoleAssignment e
SystemRoleAssignment, riutilizzando le regole di
`docs/architettura_imprenditori_profili_brand.md` senza creare un secondo sistema
di autorizzazione.

Distinguere superadmin, amministrazione FlowPulse, amministrazione GeneraImpresa e
responsabilità degli imprenditori sui progetti. Valutare esplicitamente confini e
compatibilità di `admin_flowpulse`, `admin_generaimpresa`,
`gestore_generaimpresa` e `imprenditore_generaimpresa`.

Adeguare database e policy soltanto dopo l'approvazione di perimetri, migrazione e
collaudo. Il progetto non riorganizza le cartelle e non modifica deploy o produzione.
