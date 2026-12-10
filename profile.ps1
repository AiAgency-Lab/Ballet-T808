# --- Workspace Execution Helpers -----------------------------------------
$PulseDir = "C:\SPACE\deploy_package\robdoe_pulse"
if (-not (Test-Path $PulseDir)) { [void](New-Item -ItemType Directory -Path $PulseDir -Force) }

$PulseFile = Join-Path $PulseDir "pulse.log"
if (-not (Test-Path $PulseFile)) { [void](New-Item -ItemType File -Path $PulseFile -Force) }

function Write-RobWitness {
    param([string]$Tag, [string]$Energy, [string]$Element)
    $stamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss.fff"
    $line  = "[$stamp][$Tag][$Energy][$Element] STATE-WITNESS"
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
