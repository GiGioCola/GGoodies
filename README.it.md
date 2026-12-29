# GGoodies

Piccoli strumenti per Windows realizzati da **GG** — gratuiti, pronti all'uso, senza installazione.

🇬🇧 [Read in English](README.md)

> Questa repository contiene solo documentazione e **rilasci binari**. Il codice sorgente non è pubblicato.

## Strumenti

| Strumento | Cosa fa | Stato | Download |
|-----------|---------|-------|----------|
| <img src="tools/pinzo/pinzo.png" width="32"> [**Pinzo**](tools/pinzo/README.md) | Unisce PDF e immagini in un unico PDF, con una simpatica graffetta come mascotte | ✅ Disponibile | [Ultima release](../../releases?q=pinzo&expanded=true) |
| **Elimina sicuro** | Elimina in modo definitivo una cartella (sovrascrive, rinomina, cancella) | 🚧 In arrivo | — |
| **Controllo libreria Calibre** | Controllo in sola lettura di una libreria Calibre | 🚧 In arrivo | — |
| **Controllo libreria musicale** | Controllo in sola lettura di una cartella musicale | 🚧 In arrivo | — |
| <img src="tools/lemon-game/lemon-game.png" width="32"> [**Lemon Game**](tools/lemon-game/README.md) | Un piccolo gioco | ✅ Disponibile | [Ultima release](../../releases?q=limone&expanded=true) |
| <img src="tools/renamify-desktop/icon.png" width="32"> [**Renamify Desktop**](tools/renamify-desktop/README.md) | App desktop veloce e sicura per rinominare file in blocco | ✅ Disponibile | [Ultima release](../../releases?q=renamify&expanded=true) |
| <img src="tools/ggpix-studio/icon.png" width="32"> [**GGPix Studio**](ggpix-studio/README.md) | App desktop per convertire, ridimensionare, ritagliare e scontornare immagini in blocco | ✅ Disponibile | [Ultima release](../../releases?q=ggpix&expanded=true) |

## Come installare

1. Apri la pagina **[Releases](../../releases)** e scegli lo strumento (ogni strumento ha le proprie release, con tag `<strumento>-v<versione>`).
2. Scarica il file `.exe` dalla sezione *Assets*.
3. (Facoltativo) Verifica il download con il file `SHA256SUMS.txt` pubblicato in ogni release:
   ```powershell
   Get-FileHash .\pinzo-1.0.0-win-x64.exe -Algorithm SHA256
   ```
4. Fai doppio clic sul file. Fine: non c'è nulla da installare.

### Windows SmartScreen / antivirus

Gli eseguibili non sono firmati digitalmente, quindi Windows può mostrare *"Il PC è stato protetto da Windows"* e alcuni antivirus possono segnalare falsi positivi. Se ti fidi del download (controlla lo SHA-256!), clicca **Ulteriori informazioni → Esegui comunque**.

## Segnalazioni

Hai trovato un errore o hai un'idea? [Apri una segnalazione](../../issues/new/choose) oppure scrivi a **giuseppe.colabufo@m4x.org**.

## Licenza

Uso libero, personale e professionale, fornito "così com'è". Vedi [LICENSE.md](LICENSE.md).
