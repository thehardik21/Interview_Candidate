<#
install-ffmpeg.ps1

Attempt to install or configure FFmpeg on Windows.
This script will try the following (in order):
  1) Use winget to install Gyan.FFmpeg (recommended)
  2) Use Chocolatey to install ffmpeg
  3) Download a static build and extract to C:\tools\ffmpeg (current-user fallback)

The script does not persist PATH permanently by default (requires admin or user env modification).
Run from an elevated PowerShell when using system installers.
#>

set -e

function Write-Info($msg){ Write-Host "[INFO] $msg" -ForegroundColor Cyan }
function Write-Warn($msg){ Write-Host "[WARN] $msg" -ForegroundColor Yellow }
function Write-ErrorAndExit($msg){ Write-Host "[ERROR] $msg" -ForegroundColor Red; exit 1 }

Write-Info "Checking for ffmpeg already installed..."
if (Get-Command ffmpeg -ErrorAction SilentlyContinue) {
    Write-Info "ffmpeg is already available: $(ffmpeg -version | Select-Object -First 1)"
    exit 0
}

Write-Info "Trying winget (recommended on modern Windows)..."
if (Get-Command winget -ErrorAction SilentlyContinue) {
    try {
        winget install --id Gyan.FFmpeg -e --accept-package-agreements --accept-source-agreements
        if (Get-Command ffmpeg -ErrorAction SilentlyContinue) {
            Write-Info "Installed ffmpeg with winget successfully."
            ffmpeg -version | Select-Object -First 1
            exit 0
        }
    } catch {
        Write-Warn "winget install either failed or did not provide ffmpeg on PATH. Continuing to other options."
    }
} else {
    Write-Warn "winget not available on this system."
}

Write-Info "Trying Chocolatey (choco) next..."
if (Get-Command choco -ErrorAction SilentlyContinue) {
    try {
        choco install ffmpeg -y
        if (Get-Command ffmpeg -ErrorAction SilentlyContinue) {
            Write-Info "Installed ffmpeg with Chocolatey successfully."
            ffmpeg -version | Select-Object -First 1
            exit 0
        }
    } catch {
        Write-Warn "choco install failed or ffmpeg not available on PATH after install."
    }
} else {
    Write-Warn "Chocolatey is not available on this system."
}

Write-Info "Falling back to manual download (will place binaries under C:\tools\ffmpeg)"
$toolsDir = 'C:\tools\ffmpeg'
New-Item -ItemType Directory -Path $toolsDir -Force | Out-Null

$downloadUrl = 'https://www.gyan.dev/ffmpeg/builds/ffmpeg-release-essentials.zip'
$tmpZip = Join-Path -Path $env:TEMP -ChildPath "ffmpeg-static.zip"
Write-Info "Downloading $downloadUrl ..."
try {
    Invoke-WebRequest -Uri $downloadUrl -OutFile $tmpZip -UseBasicParsing -ErrorAction Stop
} catch {
    Write-ErrorAndExit "Failed to download ffmpeg from $downloadUrl. Please install ffmpeg manually from https://ffmpeg.org/download.html"
}

Write-Info "Extracting to $toolsDir ..."
try {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    [System.IO.Compression.ZipFile]::ExtractToDirectory($tmpZip, $toolsDir)
} catch {
    Write-Warn "Extraction via .NET failed. Trying Expand-Archive..."
    try {
        Expand-Archive -Path $tmpZip -DestinationPath $toolsDir -Force
    } catch {
        Write-ErrorAndExit "Expand-Archive also failed. Clean up $tmpZip and extract manually."
    }
}

# The archive from gyan.dev typically has a top-level folder like 'ffmpeg-<ver>-essentials_build' with bin inside
$subDirs = Get-ChildItem -Directory -Path $toolsDir | Select-Object -First 1
if ($subDirs) {
    $bin = Join-Path -Path $subDirs.FullName -ChildPath 'bin'
    if (Test-Path $bin) {
        $binPath = $bin
    } else {
        # sometimes bin is in the top level
        $binPath = Join-Path -Path $toolsDir -ChildPath 'bin'
    }
} else {
    $binPath = Join-Path -Path $toolsDir -ChildPath 'bin'
}

if (-not (Test-Path $binPath)) {
    Write-Warn "Can't find ffmpeg 'bin' in archive. Inspect $toolsDir and move ffmpeg.exe to a folder on PATH manually."
    Write-Info "Temporary download saved to: $tmpZip"
    exit 1
}

Write-Info "Temporarily updating PATH for this session so ffmpeg is available."
$env:PATH = "$binPath;$env:PATH"

if (Get-Command ffmpeg -ErrorAction SilentlyContinue) {
    Write-Info "ffmpeg is now available for this session: $(ffmpeg -version | Select-Object -First 1)"
    Write-Host "
To make ffmpeg available permanently, add the folder
   $binPath
to your User or System PATH environment variable.
You can do this through Windows Settings -> Environment Variables or via setx in PowerShell (note: setx changes require a new shell to take effect)."
    exit 0
} else {
    Write-ErrorAndExit "ffmpeg still not available after extraction. Please install manually and add to PATH."
}
