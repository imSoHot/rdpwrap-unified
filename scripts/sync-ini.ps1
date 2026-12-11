$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $PSScriptRoot
$source = Join-Path $root 'config\rdpwrap.ini'

if (-not (Test-Path $source)) {
    throw "Canonical config not found: $source"
}

$targets = @(
    (Join-Path $root 'rdpwrap.ini'),
    (Join-Path $root 'bin\rdpwrap.ini')
)

foreach ($target in $targets) {
    $dir = Split-Path -Parent $target
    if (-not (Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
    }
    Copy-Item -Path $source -Destination $target -Force
    Write-Host "[+] Synced -> $target"
}

Write-Host "[*] Done. Remember to commit the updated copies."
