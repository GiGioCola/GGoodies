# Changelog

Tutte le modifiche principali a questo progetto saranno documentate in questo file.

## - 2026-12-29
### Aggiunto
- **Interfaccia grafica Dark Mode:** layout ridisegnato, moderno e ridimensionabile con pannello laterale per i controlli e canvas centrale per l'anteprima.
- **Anteprima visiva in tempo reale:** possibilità di caricare uno screenshot di prova (`Carica Immagine Test...`) con maschera di oscuramento, riquadro di ritaglio, linea centrale per lo split e anteprima delle dimensioni in pixel.
- **Calibrazione interattiva e rilevamento automatico:** slider precisi per regolare i 4 margini (`Sinistra`, `Destra`, `Alto`, `Basso`), pulsante `Reset` ai valori predefiniti e funzione `Auto-Rileva` per individuare automaticamente l'area bianca delle pagine.
- **Elaborazione asincrona (multi-threading):** esecuzione in background senza blocchi della GUI con barra di avanzamento e pulsante `Annulla`.
- **Gestione sicura dei file e logging:** selezione esplicita del comportamento su file esistenti (`Salta`, `Rinomina`, `Sovrascrivi` con richiesta di conferma), pannello log eventi con timestamp e pulsante `Apri Output`.
- **Persistenza impostazioni:** salvataggio automatico delle ultime cartelle e dei parametri di ritaglio in `~/.photosi_cropper/config.json`.
- **Modularizzazione metadati:** spostamento di nome app, versione, autore e contatti nel file dedicato `app_info.py`.

## - 2026-12-29
### Aggiunto
- Nuova finestra **Info / About** accessibile dall'interfaccia con versione, descrizione e contatti.
- Supporto diretto per icona personalizzata `icon.png` con conversione automatica in `icon.ico`.
- Centralizzazione della versione (`APP_VERSION`) nel codice.

## - 2026-12-28
### Aggiunto
- Interfaccia grafica desktop basata su `tkinter` / `ttk` con supporto High-DPI.
- Selezione cartella di input e compilazione automatica della cartella di output (`pagine_ritagliate`).
- Coordinate percentuali calibrate per l'editor web di PhotoSì (`0.074`, `0.215`, `0.926`, `0.803`).
- Opzione per dividere automaticamente pagina sinistra (`_sx`) e pagina destra (`_dx`).
- Barra di avanzamento in tempo reale e script `.bat` per avvio rapido e compilazione `.exe`.
