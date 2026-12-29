# GGoodies

Small, handy Windows tools by **GG** — free to download, ready to run, no installation needed.

🇮🇹 [Leggi in italiano](README.it.md)

> This repository only hosts documentation and **binary releases**. The source code is not published.

## Tools

| Tool | What it does | Status | Download |
|------|--------------|--------|----------|
| <img src="tools/pinzo/pinzo.png" width="32"> [**Pinzo**](tools/pinzo/README.md) | Merge PDFs and images into a single PDF, with a friendly paper-clip mascot | ✅ Available | [Latest release](../../releases?q=pinzo&expanded=true) |
| **Secure Delete** | Permanently erase a folder (overwrite, rename, delete) | 🚧 Coming soon | — |
| **Calibre Library Audit** | Read-only health check for a Calibre library | 🚧 Coming soon | — |
| **Music Library Audit** | Read-only health check for a music folder | 🚧 Coming soon | — |
| <img src="tools/lemon-game/lemon-game.png" width="32"> [**Lemon Game**](tools/lemon-game/README.md) | A small game | ✅ Available | [Latest release](../../releases?q=limone&expanded=true) |
| <img src="tools/renamify-desktop/icon.png" width="32"> [**Renamify Desktop**](tools/renamify-desktop/README.md) | A fast and safe desktop batch file renamer | ✅ Available | [Latest release](../../releases?q=renamify&expanded=true) |
| <img src="tools/ggpix-studio/icon.png" width="32"> [**GGPix Studio**](ggpix-studio/README.md) | Desktop app to batch convert, resize, crop, and remove image backgrounds | ✅ Available | [Latest release](../../releases?q=ggpix&expanded=true) |


## How to install

1. Open the **[Releases](../../releases)** page and pick the tool you want (each tool has its own releases, tagged `<tool>-v<version>`).
2. Download the `.exe` from the *Assets* section.
3. (Optional) Verify the download against `SHA256SUMS.txt` published with each release:
   ```powershell
   Get-FileHash .\pinzo-1.0.0-win-x64.exe -Algorithm SHA256
   ```
4. Double-click the file. That's it — nothing to install.

### Windows SmartScreen / antivirus

The executables are not code-signed, so Windows may show *"Windows protected your PC"*, and some antivirus products may flag them as false positives. If you trust the download (check the SHA-256!), click **More info → Run anyway**.

## Feedback

Found a bug or have an idea? [Open an issue](../../issues/new/choose) or write to **giuseppe.colabufo@m4x.org**.

## License

Free to use for personal and professional purposes, provided as-is. See [LICENSE.md](LICENSE.md).
