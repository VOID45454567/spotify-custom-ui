[CmdletBinding()]
param()

$ErrorActionPreference = 'Continue'
$repoRoot = Split-Path -Parent $PSScriptRoot
$checks = [System.Collections.Generic.List[object]]::new()
function Add-Check([string]$Name, [bool]$Passed, [string]$Detail) { $checks.Add([pscustomobject]@{Check=$Name; Passed=$Passed; Detail=$Detail}) }

foreach ($path in @('theme','extensions','scripts','docs','docs/screenshots')) { Add-Check "Directory $path" (Test-Path -LiteralPath (Join-Path $repoRoot $path) -PathType Container) $path }
foreach ($path in @('AGENTS.md','docs/DESIGN.md','theme/color.ini','theme/user.css','scripts/install.ps1','scripts/apply.ps1','scripts/validate.ps1','scripts/restore.ps1','scripts/dev.ps1','README.md','docs/ROADMAP.md')) { Add-Check "File $path" (Test-Path -LiteralPath (Join-Path $repoRoot $path) -PathType Leaf) $path }
$color = Join-Path $repoRoot 'theme/color.ini'
if (Test-Path $color) { $content = Get-Content -Raw $color; Add-Check 'color.ini structure' ($content -match '\[Base\]' -and $content -match 'main\s*=\s*0C0C0C' -and $content -match 'text\s*=\s*E6E6E6') 'Base palette present' }
$scripts = Get-ChildItem -LiteralPath (Join-Path $repoRoot 'scripts') -Filter '*.ps1' -File -ErrorAction SilentlyContinue | Where-Object { $_.Name -ne 'validate.ps1' } | Get-Content -Raw
Add-Check 'No hard-coded local paths' (-not ($scripts -match '(?i)([A-Z]:\\|AppData\\|Users\\[^\\]+)')) 'Scripts use dynamic paths'
$spicetify = Get-Command spicetify -ErrorAction SilentlyContinue
Add-Check 'spicetify command available' ($null -ne $spicetify) 'Required for path resolution'
if ($spicetify) {
    $userData = (& spicetify path userdata 2>$null | Select-Object -Last 1).Trim()
    $userDataExists = [bool]($userData -and (Test-Path -LiteralPath $userData -PathType Container))
    Add-Check 'spicetify path userdata resolves' $userDataExists $userData
    if ($userDataExists) {
        $themesPath = Join-Path (Resolve-Path -LiteralPath $userData).Path 'Themes'
        $themesReady = (Test-Path -LiteralPath $themesPath -PathType Container) -or (Test-Path -LiteralPath (Split-Path -Parent $themesPath) -PathType Container)
        Add-Check 'Derived Themes path is safe' $themesReady $themesPath
    } else { Add-Check 'Derived Themes path is safe' $false 'Skipped because userdata did not resolve' }
}
$css = Get-Content -Raw (Join-Path $repoRoot 'theme/user.css') -ErrorAction SilentlyContinue
Add-Check 'No global image grayscale' (-not ($css -match '(?i)(filter\s*:.*grayscale|img\s*\{[^}]*filter)')) 'Artwork filters absent'
$broad = [regex]::Matches($css, '(?m)^\s*(html|body|\*)\s*\{')
if ($broad.Count) { Write-Warning "Review broad CSS selector(s): $($broad.Value -join ', ')" } else { Write-Host 'PASS: no obvious broad CSS selectors found.' }
$fails = @($checks | Where-Object { -not $_.Passed })
$checks | Format-Table -AutoSize
if ($fails.Count) { Write-Error "VALIDATION FAILED: $($fails.Count) check(s) failed."; exit 1 }
if (Get-Command spicetify -ErrorAction SilentlyContinue) { Write-Host 'PASS: spicetify command is available.' } else { Write-Warning 'WARN: spicetify command is not available; live path checks were skipped.' }
Write-Host 'VALIDATION PASSED: repository checks are non-destructive.'
