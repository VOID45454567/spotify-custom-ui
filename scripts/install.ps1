[CmdletBinding()]
param(
    [switch]$Apply
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot

function Get-SpicetifyCommand {
    $command = Get-Command spicetify -ErrorAction SilentlyContinue
    if (-not $command) {
        throw "Spicetify was not found on PATH. Install Spicetify separately, then reopen PowerShell. No changes were made."
    }
    return $command
}

function Get-SpicetifyUserData {
    $value = (& spicetify path userdata 2>$null | Select-Object -Last 1).Trim()
    if (-not $value -or -not (Test-Path -LiteralPath $value -PathType Container)) {
        throw 'Spicetify did not return an existing userdata directory. No changes were made.'
    }
    return (Resolve-Path -LiteralPath $value).Path
}

try {
    [void](Get-SpicetifyCommand)
    $userData = Get-SpicetifyUserData
    $themes = Join-Path $userData 'Themes'
    Write-Host "Spicetify detected."
    Write-Host "Repository: $repoRoot"
    Write-Host "Spicetify user data: $userData"
    if (Test-Path -LiteralPath $themes -PathType Container) { Write-Host "Spicetify themes: $themes" } else { Write-Warning "Spicetify themes directory is not present yet: $themes (it can be created during approved deployment)." }
    Write-Host "This script does not change the live installation unless -Apply is supplied and confirmed."

    if ($Apply) {
        $confirmation = Read-Host "Type APPLY to deploy the VOID theme"
        if ($confirmation -cne 'APPLY') { Write-Host 'Cancelled. No changes were made.'; exit 0 }
        & (Join-Path $PSScriptRoot 'apply.ps1') -ConfirmLive
    }
} catch {
    Write-Error $_
    exit 1
}
