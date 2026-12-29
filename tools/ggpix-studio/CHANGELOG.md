# Changelog

Tutte le modifiche rilevanti a **ggpix-studio** saranno documentate in questo file.

Il formato è basato su [Keep a Changelog](https://keepachangelog.com) e il progetto aderisce al [Semantic Versioning](https://semver.org).

## - 2026-12-29

### Aggiunto
- **Rimozione Sfondo AI (`Remove Background`)**: integrazione locale di `rembg` con switch dedicato nell'interfaccia grafica e anteprima in tempo reale.
- **PDF Multipagina**: possibilità di unire tutte le immagini elaborate in un unico file `ggpix_document.pdf` tramite `ImageProcessor.save_multipage_pdf`.
- **Coda File Riordinabile**: pannello interattivo per selezionare i file in coda, spostarli su/giù (`▲` / `▼`) o rimuoverli prima dell'esportazione.
- **Suite di Test Unitari (`test_image_core.py`)**: copertura completa per ritaglio, rescale, `.ico` multi-risoluzione, PDF multipagina e test mockati per la rimozione dello sfondo.
- **Icona Personalizzata**: aggiunta dell'icona vettoriale `icon.png` e aggiornamento di `requirements.txt`.

## - 2026-12-29

### Aggiunto
- Interfaccia grafica desktop con tema scuro basata su `CustomTkinter`.
- Supporto al caricamento multiplo tramite dialogo file e Drag & Drop nativo (`tkinterdnd2`).
- Motore di elaborazione immagini (`ImageProcessor`) basato su `Pillow` con correzione automatica dell'orientamento EXIF.
- Ritaglio automatico centrato per formati predefiniti (`1:1`, `4:3`, `16:9`, `9:16`, `3:2`).
- Ridimensionamento tramite slider percentuale (10%–200%) o larghezza massima in pixel.
- Esportazione simultanea verso `PNG`, `JPG`, `WEBP`, `ICO`, `BMP`, `TIFF` e `PDF`.
- Gestione automatica della trasparenza (sfondo bianco per formati senza canale alfa).
- Opzioni di controllo qualità, gestione collisioni nomi file ed esportazione in archivio `.ZIP`.
