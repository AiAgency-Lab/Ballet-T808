param([int]$MaxTicks = 20)
$carbonNode = "C:\SPACE\deploy_package\node_C_carbon"
Write-Host "[DIAMOND STATE]: Virtual bridge running $MaxTicks ticks on 40MHz matrix..." -ForegroundColor Cyan

for ($t = 1; $t -le $MaxTicks; $t++) {
    $timestamp  = (Get-Date -Format "yyyyMMdd_HHmmss_fff")
    $fileName   = "packet_$timestamp.raw"
    $targetFile = Join-Path $carbonNode $fileName

    "DIAMOND_STATE_CORE_UNCRUSHABLE_PULSE_TICK_$t" | Out-File -FilePath $targetFile -Encoding ascii -Force
    Write-Host "[TICK $t/$MaxTicks]: Circulation passed via Carbon Lymph Node." -ForegroundColor Green
    Start-Sleep -Milliseconds 50
}
