[CmdletBinding()]
param(
    [switch]$ConfirmLive
)

$ErrorActionPreference = 'Stop'
function Get-SpicetifyUserData {
    if (-not (Get-Command spicetify -ErrorAction SilentlyContinue)) { throw 'Spicetify was not found on PATH. No changes were made.' }
    $value = (& spicetify path userdata 2>$null | Select-Object -Last 1).Trim()
    if (-not $value -or -not (Test-Path -LiteralPath $value -PathType Container)) { throw 'Unable to resolve an existing Spicetify userdata directory. No changes were made.' }
    return (Resolve-Path -LiteralPath $value).Path
}

try {
    $target = Join-Path (Join-Path (Get-SpicetifyUserData) 'Themes') 'VOID'
    Write-Host "Planned live change: remove only the deployed VOID theme directory '$target'."
    Write-Host 'User data, unrelated themes, extensions, and settings will be preserved.'
    if (-not $ConfirmLive) { throw 'Live restore requires explicit -ConfirmLive approval. No changes were made.' }
    $answer = Read-Host 'Type RESTORE to continue'
    if ($answer -cne 'RESTORE') { Write-Host 'Cancelled. No changes were made.'; exit 0 }
    if (Test-Path -LiteralPath $target) { Remove-Item -LiteralPath $target -Recurse -Force; Write-Host 'Deployed VOID theme removed.' } else { Write-Host 'VOID theme directory was not found. No changes were made.' }
} catch { Write-Error $_; exit 1 }
