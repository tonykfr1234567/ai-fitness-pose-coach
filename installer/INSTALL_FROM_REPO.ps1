param(
    [switch]$Check,
    [switch]$InstallNow,
    [switch]$Update,
    [switch]$NoBrowser,
    [switch]$Lan,
    [int]$Port = 8765
)

$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$isCheck = $Check -or ($args -contains '--check') -or ($args -contains '-check') -or ($args -contains 'check')
$isUpdate = $Update -or ($args -contains '--update')
$isNoBrowser = $NoBrowser -or ($args -contains '--no-browser')
$isLan = $Lan -or ($args -contains '--lan')

$Repo = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$ServerScript = Join-Path $Repo 'installer\launch_server.py'

function Find-RealPython {
    $candidates = @()
    try {
        $whereOut = & where.exe python 2>$null
        foreach ($p in $whereOut) {
            if ($p -and ($p -notmatch 'WindowsApps')) { $candidates += ,@($p, @()) }
        }
    } catch {}
    if (Get-Command py -ErrorAction SilentlyContinue) {
        $candidates += ,@('py', @('-3'))
    }
    $localPyRoot = Join-Path $env:LOCALAPPDATA 'Programs\Python'
    if (Test-Path $localPyRoot) {
        Get-ChildItem -Path $localPyRoot -Directory -Filter 'Python3*' | Sort-Object Name -Descending | ForEach-Object {
            $exe = Join-Path $_.FullName 'python.exe'
            if (Test-Path $exe) { $candidates += ,@($exe, @()) }
        }
    }
    foreach ($base in @('C:\', $env:ProgramFiles)) {
        if ($base -and (Test-Path $base)) {
            Get-ChildItem -Path $base -Directory -Filter 'Python3*' -ErrorAction SilentlyContinue | Sort-Object Name -Descending | ForEach-Object {
                $exe = Join-Path $_.FullName 'python.exe'
                if (Test-Path $exe) { $candidates += ,@($exe, @()) }
            }
        }
    }

    foreach ($cand in $candidates) {
        $exe = $cand[0]
        $prefix = $cand[1]
        try {
            $checkArgs = @() + $prefix + @('-c', "import sys; raise SystemExit(0 if sys.version_info >= (3, 7) and 'windowsapps' not in sys.executable.lower() else 1)")
            & $exe @checkArgs 2>$null | Out-Null
            if ($LASTEXITCODE -eq 0) {
                return @{ Exe = $exe; Args = $prefix }
            }
        } catch {}
    }
    return $null
}

$requiredFiles = @(
    'index.html',
    'manifest.webmanifest',
    'sw.js',
    'css\styles.css',
    'js\app.js',
    'js\equipment-pose.js',
    'js\physique-simulator.js',
    'js\prescription-store.js',
    'js\checkin-compare.js',
    'installer\launch_server.py'
)

$missing = @()
foreach ($rel in $requiredFiles) {
    if (-not (Test-Path -LiteralPath (Join-Path $Repo $rel))) {
        $missing += $rel
    }
}
if ($missing.Count -gt 0) {
    throw "Missing required project files: $($missing -join ', ')"
}

if ($isUpdate) {
    if ((Test-Path (Join-Path $Repo '.git')) -and (Get-Command git -ErrorAction SilentlyContinue)) {
        Write-Host '[UPDATE] Pulling latest commits from origin...' -ForegroundColor Cyan
        & git -C $Repo pull --ff-only
        if ($LASTEXITCODE -ne 0) {
            Write-Warning 'git pull did not fast-forward. Please resolve local changes or download the latest Release ZIP/APK.'
        } else {
            Write-Host '[PASS] Repository updated to latest version.' -ForegroundColor Green
        }
    } else {
        Write-Host '[INFO] This folder was downloaded as a ZIP (no .git metadata).' -ForegroundColor Yellow
        Write-Host '       Download the latest release ZIP or Android APK from:' -ForegroundColor Yellow
        Write-Host '       https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases' -ForegroundColor Cyan
    }
    exit 0
}

$py = Find-RealPython
if (-not $py) {
    if ($isCheck) {
        Write-Host '[CHECK] Python 3.7+ not found. Run INSTALL.bat to auto-install Python 3.12 via winget.' -ForegroundColor Yellow
        exit 1
    }
    Write-Host '[SETUP] Python 3 not found. Installing Python 3.12 via winget...' -ForegroundColor Cyan
    if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
        throw 'winget not found. Please install Python 3.12 from https://www.python.org/downloads/ and re-run.'
    }
    & winget install -e --id Python.Python.3.12 --accept-package-agreements --accept-source-agreements
    $py = Find-RealPython
    if (-not $py) {
        throw 'Python 3.12 installation finished, but python.exe was not detected. Please reopen this terminal and run again.'
    }
}

if ($isCheck) {
    Write-Host "[OK] Python detected: $($py.Exe) $($py.Args -join ' ')" -ForegroundColor Green
    Write-Host "[OK] All $($requiredFiles.Count) core PWA files verified." -ForegroundColor Green
    Write-Host 'CHECK=PASS' -ForegroundColor Green
    exit 0
}

$launchArgs = @() + $py.Args + @($ServerScript, '--port', "$Port")
if ($isNoBrowser) { $launchArgs += '--no-browser' }
if ($isLan) { $launchArgs += '--lan' }

Write-Host "[LAUNCH] Starting AI Fitness Pose Coach v2 on port $Port..." -ForegroundColor Green
Set-Location -LiteralPath $Repo
& $py.Exe @launchArgs
exit $LASTEXITCODE
