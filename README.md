# Ludo Gym App

PWA derivata dalla struttura di Stu Gym Tracker, personalizzata per Ludovica.

- Archivio locale separato: `ludoGymApp_v1`
- Archivio foto separato: `LudoGymPhotos_v1`
- Cloud: usa il progetto Supabase configurato nel codice e richiede un account distinto per Ludovica; la sessione di autenticazione è separata tramite storageKey dedicata. La tabella `gym_tracker_data` deve avere la policy RLS già prevista per `auth.uid() = user_id`.
- Menu settimanale di quattro pasti, allergia alle banane segnalata e controllo automatico prudenziale dei risultati Open Food Facts. Leggere sempre le etichette: il controllo automatico non può garantire l'assenza di contaminazioni.
- Obiettivo calorico iniziale di 1.400 kcal e piano di allenamento sono indicativi e modificabili, non prescrizioni sanitarie.

## Pubblicazione
Caricare il contenuto della cartella nella root di un repository GitHub distinto (ad esempio `ludo-gym-app`) e abilitare GitHub Pages. Aprire il link HTTPS su iPhone e scegliere Condividi → Aggiungi alla schermata Home.
