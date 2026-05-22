# Pokémon Infinite Fusion su Android via Joiplay

Guida pratica per far girare questo progetto sul tuo telefono Android. È pensata per uso personale: niente APK distribuibile, niente compilazione nativa. Si usa **Joiplay**, l'emulatore/wrapper che esegue progetti RPG Maker XP così come sono.

## 1. Avvertenze importanti prima di iniziare

- **NON installare Joiplay dal Google Play Store.** La versione lì è ferma al 2022, non supporta MKXP-Z e **non avvia** Pokémon Essentials v19+ (quindi neanche Infinite Fusion moderna). Se hai una vecchia installazione, disinstallala prima.
- Joiplay **è ancora attivamente sviluppato** (ultimo rilascio noto: v1.21.000, febbraio 2026), ma viene distribuito **solo** tramite il sito ufficiale e Patreon del developer.
- L'ultima Joiplay non è automaticamente compatibile con l'ultima Infinite Fusion. Esiste un *version-pairing*: usa la coppia (Joiplay + plugin RPG Maker) che la community di Infinite Fusion segnala come funzionante per la tua versione del gioco.
- Il pacchetto preparato dallo script occupa ~6 GB sul telefono — assicurati di avere spazio.

## 2. Identificare la coppia di versioni compatibili

Prima di scaricare qualsiasi APK, controlla **una** di queste fonti per sapere quale coppia (Joiplay vX + plugin RPG Maker vY) è confermata funzionante con questa versione di Infinite Fusion:

- Subreddit ufficiale: `r/PokemonInfiniteFusion` (cerca "Android Joiplay")
- Server Discord ufficiale di Infinite Fusion (canale Android/Mobile)
- Wiki: `infinitefusion.fandom.com` (sezione "Playing on Android")

Annotati i numeri di versione esatti prima di proseguire. Niente "scarico l'ultima e vediamo" — qui non funziona.

## 3. Installare Joiplay e il plugin RPG Maker

1. Disinstalla eventuali versioni vecchie di Joiplay e del plugin RPG Maker dal telefono.
2. Scarica l'APK di **Joiplay** (versione indicata al passo 2) da uno di questi canali ufficiali:
   - `joiplay.org`
   - `joiplay.net`
   - Patreon ufficiale del developer
3. Scarica l'APK del **plugin RPG Maker per Joiplay** (versione indicata al passo 2) **dallo stesso canale**. È un APK separato e **obbligatorio**.
4. Su Android, abilita "Installa app sconosciute" per il browser/gestore file che userai.
5. Installa prima Joiplay, poi il plugin RPG Maker. Apri Joiplay almeno una volta per inizializzarlo.

> Evita mirror random tipo apkpure/apkmirror se non sono linkati dalle fonti ufficiali sopra: girano build modificate o vecchie che danno crash e falsi messaggi di "Joiplay non supportato".

## 4. Preparare il pacchetto del gioco

Sul computer dove hai questo repository, esegui:

```bash
bash tools/build-joiplay-package.sh
```

Lo script produce:

- `build/InfiniteFusion-Joiplay/` — cartella ripulita del gioco (senza `.exe`, `.dll` Windows, file IDE).
- `build/InfiniteFusion-Joiplay.zip` — la stessa cartella zippata, più comoda per il trasferimento.

A fine esecuzione vedrai un riepilogo con numero di file e dimensione finale.

## 5. Trasferire la cartella sul telefono

Scegli **uno** dei metodi:

- **Cavo USB**: collega il telefono al PC con "trasferimento file" attivo, copia `InfiniteFusion-Joiplay/` in `Android/Internal Storage/Games/InfiniteFusion/` (o un percorso che ricordi).
- **adb push** (se hai gli strumenti Android installati):
  ```bash
  adb push build/InfiniteFusion-Joiplay /sdcard/Games/InfiniteFusion
  ```
- **Cloud** (Google Drive, Mega, ecc.): carica `InfiniteFusion-Joiplay.zip`, scaricalo sul telefono ed estrailo in `Games/InfiniteFusion/`.

Verifica che dentro la cartella trasferita sul telefono ci siano `Game.ini`, `Data/`, `Graphics/`, `Audio/`, `Fonts/`.

## 6. Aggiungere il gioco a Joiplay

1. Apri Joiplay.
2. Tocca "+" (Aggiungi gioco) → "RPG Maker".
3. Nel selettore file, naviga fino alla cartella `InfiniteFusion/` sul telefono e seleziona il file `Game.ini`.
4. Imposta nome ("Pokémon Infinite Fusion"), eventuale icona, conferma.

## 7. Impostazioni consigliate

Tieni un dito premuto sull'icona del gioco in Joiplay → "Settings" (per gioco), e usa questi valori come punto di partenza:

- **RGSS Version**: `XP`
- **Renderer**: `Hardware` (se causa crash o glitch, prova `Software`)
- **Audio**: `Default`
- **Touch controls**: abilitati
- **Custom Fonts**: abilitato (Joiplay leggerà i `.ttf` dentro `Fonts/`)
- **RAM/cache**: se il telefono ha ≥6 GB di RAM, aumenta l'allocazione

## 8. Primo avvio e problemi comuni

- **Crash subito all'avvio**: quasi sempre è un mismatch di versione Joiplay/plugin. Torna al punto 2 e verifica le versioni.
- **Testo invisibile o caratteri quadrati**: font mancanti. Controlla che `Fonts/` sia stata trasferita e che "Custom Fonts" sia attivo in Joiplay.
- **Schermata nera dopo il titolo**: spesso renderer Hardware vs Software. Cambialo e riprova.
- **Lag/scatti**: prova "Software Renderer = OFF", chiudi altre app, aumenta la RAM allocata. Le mappe più grandi sono pesanti anche su telefoni recenti.
- **Salvataggi**: sono dentro la stessa cartella del gioco sul telefono (cerca file `.rxdata` di salvataggio creati a runtime). Per fare backup, copia l'intera cartella `InfiniteFusion/` dal telefono.
- **"Script error"** durante una scena specifica: prima di toccare i `.rb`, controlla se la community segnala già la patch ufficiale per quella versione del gioco/Joiplay. Modifica gli script solo se serve davvero.

## 9. Aggiornare il gioco in futuro

Quando esce una nuova versione di Infinite Fusion:
1. Sostituisci il contenuto del repo con la nuova versione.
2. Ri-esegui `bash tools/build-joiplay-package.sh`.
3. Cancella la vecchia cartella sul telefono e trasferisci la nuova.
4. Verifica di nuovo la compatibilità Joiplay/plugin (potrebbe richiedere un aggiornamento anche di quelli).

Buon gioco.
