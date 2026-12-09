# AniVault 1.0 — guida pratica

## Prova locale
Apri index.html in Chrome/Edge. Il catalogo iniziale contiene 2.757 schede. L'app non richiede Node o un server per la modalità locale. Per trasferire i dati dalla 0.9: Impostazioni > Esporta JSON nella vecchia versione, poi Importa backup nella nuova. Il browser può separare lo storage tra file. Per il catalogo completo: dalla release https://github.com/manami-project/anime-offline-database/releases/tag/2026-27 scarica `anime-offline-database-minified.json` (59,4 MB) e usa Enciclopedia > Importa archivio completo. Il numero effettivo dopo la deduplicazione apparirà nel sito. L'archivio è del 4 luglio 2026, non è un feed in tempo reale.

## Pubblica su GitHub Pages
1. Estrai questo ZIP. Crea un repository nuovo, ad esempio anivault, pubblico se vuoi utilizzare GitHub Pages sul piano Free. Non inserire dati personali, backup, token o password nel repository pubblico.
2. Carica i file della cartella estratta alla radice del repository, INCLUSA la cartella nascosta `.github/workflows/pages.yml` (con Git o tramite creazione manuale del file nel browser). Il ramo deve essere main.
3. Settings > Pages > Source: GitHub Actions. In Actions scegli Publish AniVault > Run workflow (se non è già partito). Il workflow scarica il dataset originale, verifica SHA-256 e numero minimo di record, pubblica index.html, CREDITS.md e catalog.json. In caso di download non riuscito non pubblica un archivio fittizio. Dopo il deploy, apri il link indicato da GitHub Pages. Il catalogo verrà importato automaticamente dal sito e conservato in IndexedDB.
4. Prima di pubblicare, controlla i diritti delle immagini e l'attribuzione (CREDITS.md). Se usi TMDB pubblicamente aggiungi un logo approvato. Puoi utilizzare il sito senza immagini di terzi e senza account.

## Immagini autentiche
In Impostazioni > Immagini e ricerca online, ottieni un token API Read Access dal tuo account TMDB (https://www.themoviedb.org/settings/api). Incollalo e premi Collega TMDB. Il token è tenuto in memoria per la sessione, non nel repository. Le copertine visibili vengono cercate progressivamente; se una corrispondenza non è certa puoi cercarla manualmente dalla scheda. Il catalogo importato conserva riferimenti alle foto; l'opzione di visualizzarli è disattivata finché non confermi di avere il diritto di usarli. Le immagini non sono incluse nel pacchetto, serve connessione. Non vengono create immagini con IA. Le informazioni non disponibili restano tali. TMDB permette uso non commerciale con attribuzione secondo le sue condizioni, da accettare.

## Supabase (facoltativo, progetto dedicato)
1. Crea un progetto sul piano Free e abilita autenticazione email con conferma indirizzo.
2. SQL Editor > New query, incolla `supabase.sql` ed esegui una sola volta su progetto nuovo. Se hai già eseguito lo schema 0.8, esegui soltanto la parte 1.0 (tabella anivault_vault e policy). Non riutilizzare dati di Courtside.
3. Copia URL progetto e chiave anon/publishable (MAI service_role o secret key). In AniVault > Amici > Connessione online, inserisci URL, chiave e credenziali email. Registrati, conferma l'email, poi accedi. La sessione cloud è temporanea.
4. Usa le funzioni di scambio profili e liste mediante UUID, oppure Backup cloud privato > Salva nel cloud / Recupera dal cloud. Il recupero richiede conferma e sostituisce la bacheca locale attiva. Non c'è sincronizzazione automatica multi-dispositivo o chat live.
5. Testa con due account: ciascuno deve leggere solo il proprio backup, e gli scambi solo se mittente/destinatario. Nessun progetto cloud viene creato da questo ZIP.

## Limiti / test
Controllo sintattico Node e test simulati di navigazione, importazione, immagini, ricerca corrispondenze e backup. Browser completo, download rete, workflow GitHub e API/Supabase reali non verificati in questo ambiente. I servizi esterni richiedono configurazione personale, non sono attivi automaticamente. GitHub/Supabase/TMDB offrono condizioni o piani gratuiti da rispettare; non sono garanzia di gratuità perpetua. Il catalogo iniziale rimane parziale. Le date e i metadati incompleti non vengono inventati. L'app è una release candidata per il collaudo, non un sito già pubblicato.
