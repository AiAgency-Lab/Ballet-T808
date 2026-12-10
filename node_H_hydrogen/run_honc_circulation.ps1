param([int]$MaxCycles = 20)
$carbonNode = "C:\SPACE\deploy_package\node_C_carbon"
if (-not (Test-Path $carbonNode)) { [void](New-Item -ItemType Directory -Path $carbonNode -Force) }
$targetFile = Join-Path $carbonNode "latest_pulse.raw"

for ($c = 1; $c -le $MaxCycles; $c++) {
    $timestamp = Get-Date -Format "yyyyMMdd_HHmmss_fff"
    $record    = "CYCLE:$c|UTC:$timestamp|STATUS:ACTIVE"
    [System.IO.File]::WriteAllText($targetFile, $record, [System.Text.Encoding]::ASCII)
    Write-Host "[52ms TICK $c/$MaxCycles]: $record" -ForegroundColor Green
    Start-Sleep -Milliseconds 52
}