# --- Diamond State Sovereign Execution Surface -------------------------
$PulseDir = "C:\SPACE\deploy_package\robdoe_pulse"
if (-not (Test-Path $PulseDir)) { New-Item -ItemType Directory -Path $PulseDir -Force | Out-Null }

$PulseFile = Join-Path $PulseDir "pulse.log"
if (-not (Test-Path $PulseFile)) { New-Item -ItemType File -Path $PulseFile | Out-Null }

function Write-RobWitness {
    param([string]$Tag, [string]$Energy, [string]$Element)
    $stamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss.fff"
    $line  = "[$stamp][$Tag][$Energy][$Element] DIAMOND-STATE-WITNESS"
    Add-Content -Path $PulseFile -Value $line
    Write-Host ">>> $line" -ForegroundColor Yellow
}

function tetra { Write-RobWitness "TETRA" "IGNITION"      "HYDROGEN (H)" }
function cube  { Write-RobWitness "CUBE"  "STABILIZATION" "OXYGEN (O)" }
function octa  { Write-RobWitness "OCTA"  "BALANCE"       "NITROGEN (N)" }
function icosa { Write-RobWitness "ICOSA" "EXPANSION"     "CARBON (C)" }

function robdoe {
    param([ValidateSet('tetra','cube','octa','icosa')][string]$Mode)
    & $Mode
}
