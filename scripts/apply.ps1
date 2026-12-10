[CmdletBinding()]
param(
    [switch]$ConfirmLive
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$sourceTheme = Join-Path $repoRoot 'theme'

function Get-SpicetifyUserData {
    if (-not (Get-Command spicetify -ErrorAction SilentlyContinue)) { throw 'Spicetify was not found on PATH. No changes were made.' }
    $value = (& spicetify path userdata 2>$null | Select-Object -Last 1).Trim()
    if (-not $value -or -not (Test-Path -LiteralPath $value -PathType Container)) { throw 'Unable to resolve an existing Spicetify userdata directory. No changes were made.' }
    return (Resolve-Path -LiteralPath $value).Path
}

try {
    if (-not (Test-Path -LiteralPath (Join-Path $sourceTheme 'color.ini')) -or -not (Test-Path -LiteralPath (Join-Path $sourceTheme 'user.css'))) { throw 'theme/color.ini and theme/user.css are required. No changes were made.' }
    $userData = Get-SpicetifyUserData
    $themesPath = Join-Path $userData 'Themes'
    $destination = Join-Path $themesPath 'VOID'
    Write-Host "Planned live changes: copy repository theme files to '$destination'."
    Write-Host 'No unrelated themes, extensions, or settings will be removed.'
    Write-Host 'Changing the active theme or running spicetify apply is not performed by this script.'
    if (-not $ConfirmLive) { throw 'Live deployment requires explicit -ConfirmLive approval. No changes were made.' }
    $answer = Read-Host 'Type APPLY to continue'
    if ($answer -cne 'APPLY') { Write-Host 'Cancelled. No changes were made.'; exit 0 }
    New-Item -ItemType Directory -Path $themesPath -Force | Out-Null
    New-Item -ItemType Directory -Path $destination -Force | Out-Null
    Copy-Item -LiteralPath (Join-Path $sourceTheme 'color.ini') -Destination $destination -Force
    Copy-Item -LiteralPath (Join-Path $sourceTheme 'user.css') -Destination $destination -Force
    Write-Host "VOID theme files deployed to $destination. Select VOID in Spicetify manually when ready."
} catch { Write-Error $_; exit 1 }
