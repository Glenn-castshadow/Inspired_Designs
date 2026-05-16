param()

$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$pidFile = Join-Path $projectRoot ".local-server.json"

if (-not (Test-Path -LiteralPath $pidFile)) {
  Write-Host "No tracked local server is running for this project."
  exit 0
}

try {
  $state = Get-Content -LiteralPath $pidFile -Raw | ConvertFrom-Json
  $process = Get-Process -Id $state.Pid -ErrorAction Stop
  Stop-Process -Id $process.Id
  Write-Host "Stopped local server on $($state.Url) (PID $($process.Id))."
} catch {
  Write-Host "Tracked server was not running."
} finally {
  Remove-Item -LiteralPath $pidFile -Force -ErrorAction SilentlyContinue
}
