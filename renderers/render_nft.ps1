$Obj = Get-Content "C:\SPACE\deploy_package\node_C_carbon\ngapuhi_murri_11d_motion_nft.json" -Raw | ConvertFrom-Json
for ($c = 0; $c -lt 3; $c++) {
    foreach ($frame in $Obj.AsciiFrames) {
        Clear-Host
        Write-Output "=== $($Obj.Title) [Frame $($frame.FrameIndex)] ==="
        $frame.Rows -join "`n"
        Start-Sleep -Milliseconds 350
    }
}