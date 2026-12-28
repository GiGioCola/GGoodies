<#
.SYNOPSIS
  Publishes a tool release (exe + SHA256SUMS) to the GGoodies showcase repo.

.EXAMPLE
  .\scripts\publish.ps1 -Tool pinzo -DisplayName Pinzo -Version 1.0.0 `
      -ExePath C:\path\to\Pinzo.exe -Repo your-user/ggoodies

  Creates a DRAFT release tagged pinzo-v1.0.0. Review it on GitHub, then publish
  it from the web UI (or re-run with -Publish to publish right away).
#>
param(
    [Parameter(Mandatory)] [string] $Tool,         # slug, lowercase: pinzo, secure-delete, ...
    [Parameter(Mandatory)] [string] $DisplayName,  # human name: Pinzo, Secure Delete, ...
    [Parameter(Mandatory)] [string] $Version,      # semver without "v": 1.0.0
    [Parameter(Mandatory)] [string] $ExePath,
    [string] $Repo = $env:GGOODIES_REPO,           # owner/name of the PUBLIC showcase repo
    [string] $NotesFile,                           # optional markdown with the release notes
    [string] $Platform = 'win-x64',
    [switch] $Publish,                             # default is draft
    [switch] $Prerelease
)

$ErrorActionPreference = 'Stop'

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) { throw 'GitHub CLI (gh) not found. Install it and run: gh auth login' }
if (-not $Repo) { throw 'Specify -Repo owner/name or set the GGOODIES_REPO environment variable.' }
if ($Tool -cnotmatch '^[a-z0-9]+(-[a-z0-9]+)*$') { throw 'Tool must be a lowercase slug, e.g. secure-delete.' }
if ($Version -notmatch '^\d+\.\d+\.\d+(-[0-9A-Za-z.-]+)?$') { throw 'Version must look like 1.2.3 (no leading v).' }
if (-not (Test-Path -LiteralPath $ExePath -PathType Leaf)) { throw "File not found: $ExePath" }

$tag = "$Tool-v$Version"
$ext = [IO.Path]::GetExtension($ExePath)
$assetName = "$Tool-$Version-$Platform$ext"

# Stage assets in a temp folder so the original file is never touched
$stage = Join-Path ([IO.Path]::GetTempPath()) ("ggoodies-" + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $stage | Out-Null
try {
    $asset = Join-Path $stage $assetName
    Copy-Item -LiteralPath $ExePath -Destination $asset
    $hash = (Get-FileHash -LiteralPath $asset -Algorithm SHA256).Hash.ToLower()
    $sums = Join-Path $stage 'SHA256SUMS.txt'
    [IO.File]::WriteAllText($sums, "$hash  $assetName`n", (New-Object Text.UTF8Encoding($false)))

    $notes = Join-Path $stage 'notes.md'
    $body = ''
    if ($NotesFile) { $body = (Get-Content -LiteralPath $NotesFile -Raw -Encoding UTF8) + "`n`n" }
    $body += @"
## Download / Scarica

- ``$assetName`` - Windows 10/11 64-bit, no installation / senza installazione

**SHA-256**

``````
$hash  $assetName
``````

Not code-signed: Windows SmartScreen may warn. See the [README](https://github.com/$Repo#windows-smartscreen--antivirus). /
Non firmato: SmartScreen potrebbe avvisare. Vedi il [README](https://github.com/$Repo/blob/main/README.it.md#windows-smartscreen--antivirus).
"@
    [IO.File]::WriteAllText($notes, $body, (New-Object Text.UTF8Encoding($false)))

    $ghArgs = @('release', 'create', $tag, $asset, $sums,
              '--repo', $Repo, '--title', "$DisplayName $Version", '--notes-file', $notes)
    if (-not $Publish) { $ghArgs += '--draft' }
    if ($Prerelease)   { $ghArgs += '--prerelease' }

    Write-Host "Creating release $tag on $Repo ($(if ($Publish) {'PUBLISHED'} else {'draft'}))..."
    & gh @ghArgs
    if ($LASTEXITCODE -ne 0) { throw "gh release create failed ($LASTEXITCODE)" }
    Write-Host "Done. SHA-256: $hash"
}
finally {
    Remove-Item -LiteralPath $stage -Recurse -Force -ErrorAction SilentlyContinue
}
