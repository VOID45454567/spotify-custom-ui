[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$sourceTheme = Join-Path $repoRoot 'theme'
$watcher = $null
$fileWatcher = $null
$subscriptions = @()
$eventPrefix = 'VOID.Dev.' + [guid]::NewGuid().ToString('N')

function Get-SpicetifyUserData {
    if (-not (Get-Command spicetify -ErrorAction SilentlyContinue)) { throw 'Spicetify was not found on PATH. No changes were made.' }
    $value = (& spicetify path userdata 2>$null | Select-Object -Last 1).Trim()
    if (-not $value -or -not (Test-Path -LiteralPath $value -PathType Container)) { throw 'Unable to resolve an existing Spicetify userdata directory. No changes were made.' }
    return (Resolve-Path -LiteralPath $value).Path
}

function Sync-ThemeFile([string]$Name, [string]$DeployedTheme) {
    $source = Join-Path $sourceTheme $Name
    $destination = Join-Path $DeployedTheme $Name
    Copy-Item -LiteralPath $source -Destination $destination -Force
    Write-Host ("[{0}] synchronized {1}" -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $Name)
}

try {
    foreach ($name in @('color.ini', 'user.css')) {
        if (-not (Test-Path -LiteralPath (Join-Path $sourceTheme $name) -PathType Leaf)) { throw "Repository theme file is missing: theme/$name" }
    }

    $userData = Get-SpicetifyUserData
    $deployedTheme = Join-Path (Join-Path $userData 'Themes') 'VOID'
    foreach ($name in @('color.ini', 'user.css')) {
        if (-not (Test-Path -LiteralPath (Join-Path $deployedTheme $name) -PathType Leaf)) { throw "VOID has not been deployed at '$deployedTheme'. Run the approved apply workflow first." }
    }

    Write-Host 'VOID development mode will:'
    Write-Host "- copy only theme/color.ini and theme/user.css into '$deployedTheme'"
    Write-Host '- start one supported Spicetify theme watcher with live refresh'
    Write-Host '- leave config, active theme selection, extensions, and unrelated themes unchanged'
    $answer = Read-Host 'Type DEV to start live synchronization (Ctrl+C to stop)'
    if ($answer -cne 'DEV') { Write-Host 'Cancelled. No changes were made.'; exit 0 }

    Sync-ThemeFile 'color.ini' $deployedTheme
    Sync-ThemeFile 'user.css' $deployedTheme

    $watcherInfo = [System.Diagnostics.ProcessStartInfo]::new()
    $watcherInfo.FileName = (Get-Command spicetify).Source
    $watcherInfo.Arguments = 'watch -s -l'
    $watcherInfo.UseShellExecute = $false
    $watcher = [System.Diagnostics.Process]::Start($watcherInfo)
    if (-not $watcher) { throw 'Unable to start the Spicetify watcher.' }
    Write-Host 'Spicetify watcher started. Press Ctrl+C to stop development mode.'

    $fileWatcher = [System.IO.FileSystemWatcher]::new($sourceTheme)
    $fileWatcher.Filter = '*'
    $fileWatcher.IncludeSubdirectories = $false
    $fileWatcher.EnableRaisingEvents = $true
    foreach ($eventName in @('Changed', 'Created', 'Renamed')) {
        $identifier = "$eventPrefix.$eventName"
        Register-ObjectEvent -InputObject $fileWatcher -EventName $eventName -SourceIdentifier $identifier | Out-Null
        $subscriptions += $identifier
    }

    while ($true) {
        if ($watcher.HasExited) {
            Write-Warning "Spicetify watcher stopped (exit code $($watcher.ExitCode)). Development synchronization stopped. Keep Spotify open while developing; restart dev.ps1 when ready."
            break
        }
        Start-Sleep -Milliseconds 200
        $events = @(Get-Event | Where-Object { $_.SourceIdentifier -like "$eventPrefix.*" })
        $names = $events | ForEach-Object { $_.SourceEventArgs.Name } | Where-Object { $_ -in @('color.ini', 'user.css') } | Sort-Object -Unique
        foreach ($item in $events) { Remove-Event -EventIdentifier $item.EventIdentifier -ErrorAction SilentlyContinue }
        foreach ($name in $names) {
            if (Test-Path -LiteralPath (Join-Path $sourceTheme $name) -PathType Leaf) { Sync-ThemeFile $name $deployedTheme }
        }
    }
} catch [System.Management.Automation.PipelineStoppedException] {
    Write-Host 'Development mode stopped.'
} catch {
    Write-Error $_
    exit 1
} finally {
    if ($fileWatcher) { $fileWatcher.EnableRaisingEvents = $false; $fileWatcher.Dispose() }
    foreach ($identifier in $subscriptions) {
        Unregister-Event -SourceIdentifier $identifier -ErrorAction SilentlyContinue
        Get-Event -SourceIdentifier $identifier -ErrorAction SilentlyContinue | Remove-Event -ErrorAction SilentlyContinue
    }
    if ($watcher -and -not $watcher.HasExited) { Stop-Process -Id $watcher.Id -Force -ErrorAction SilentlyContinue }
    if ($watcher) { $watcher.Dispose() }
}
