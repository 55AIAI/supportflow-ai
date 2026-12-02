param(
    [ValidateRange(1024, 65535)][int]$Port = 5080,
    [switch]$Install
)

$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path -Parent $PSScriptRoot
$venvPython = Join-Path $projectRoot '.venv\Scripts\python.exe'
Push-Location $projectRoot
try {
    if (-not (Get-Command node -ErrorAction SilentlyContinue)) { throw 'Install Node.js 22 or later.' }
    if (-not (Get-Command npm -ErrorAction SilentlyContinue)) { throw 'Install npm with Node.js.' }
    & node -e 'const [major,minor]=process.versions.node.split(".").map(Number);process.exit(major>22||(major===22&&minor>=12)?0:1)'
    if ($LASTEXITCODE -ne 0) { throw 'Node.js 22.12 or later is required.' }
    if (-not (Test-Path -LiteralPath $venvPython)) {
        & python -m venv .venv
        if ($LASTEXITCODE -ne 0) { throw 'Could not create the Python environment. Install Python 3.11-3.13.' }
        $Install = $true
    }
    & $venvPython -c 'import sys; sys.exit(0 if (3, 11) <= sys.version_info[:2] <= (3, 13) else 1)'
    if ($LASTEXITCODE -ne 0) { throw 'Python 3.11-3.13 is required.' }
    if ($Install) {
        & $venvPython -m pip install -r backend/requirements.txt
        if ($LASTEXITCODE -ne 0) { throw 'Python dependency installation failed.' }
    }
    if ($Install -or -not (Test-Path -LiteralPath 'frontend/node_modules')) {
        & npm ci --prefix frontend --no-fund
        if ($LASTEXITCODE -ne 0) { throw 'Frontend dependency installation failed.' }
    }
    & npm run build --prefix frontend
    if ($LASTEXITCODE -ne 0) { throw 'Frontend build failed.' }
    $env:PORT = "$Port"
    $env:SUPPORTFLOW_DEMO = '1'
    $env:COOKIE_SECURE = '0'
    $env:INLINE_WORKER = '1'
    $env:APP_ORIGIN = "http://127.0.0.1:$Port"
    if (-not $env:DATABASE_URL) { $env:DATABASE_URL = 'sqlite:///./data/demo.db' }
    Set-Location backend
    Write-Host "Opening the local demo server at http://127.0.0.1:$Port (Ctrl+C to stop)."
    & $venvPython -m supportflow.demo
    if ($LASTEXITCODE -ne 0) { throw 'The demo server stopped with an error.' }
}
finally {
    Pop-Location
}
