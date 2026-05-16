param(
  [int]$Port = 4173,
  [string]$BindHost = "127.0.0.1"
)

$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$pidFile = Join-Path $projectRoot ".local-server.json"
$displayHost = if ($BindHost -eq "0.0.0.0") { "localhost" } else { $BindHost }
$url = "http://${displayHost}:$Port/"

function Get-PythonLaunchCommand {
  $py = Get-Command py -ErrorAction SilentlyContinue
  if ($py) {
    return @{
      FilePath = $py.Source
      Arguments = @("-3", "-m", "http.server", $Port, "--bind", $BindHost)
    }
  }

  $python = Get-Command python -ErrorAction SilentlyContinue
  if ($python) {
    return @{
      FilePath = $python.Source
      Arguments = @("-m", "http.server", $Port, "--bind", $BindHost)
    }
  }

  throw "Python was not found. Install Python or the py launcher, then try again."
}

function Get-TrackedProcess {
  if (-not (Test-Path -LiteralPath $pidFile)) {
    return $null
  }

  try {
    $state = Get-Content -LiteralPath $pidFile -Raw | ConvertFrom-Json
    return Get-Process -Id $state.Pid -ErrorAction Stop
  } catch {
    Remove-Item -LiteralPath $pidFile -Force -ErrorAction SilentlyContinue
    return $null
  }
}

$trackedProcess = Get-TrackedProcess
if ($trackedProcess) {
  Write-Host "Server already running at $url (PID $($trackedProcess.Id))."
  exit 0
}

$listener = Get-NetTCPConnection -State Listen -LocalPort $Port -ErrorAction SilentlyContinue | Select-Object -First 1
if ($listener) {
  throw "Port $Port is already in use by PID $($listener.OwningProcess). Choose another port or stop the existing service."
}

$launch = Get-PythonLaunchCommand
$process = Start-Process -FilePath $launch.FilePath -ArgumentList $launch.Arguments -WorkingDirectory $projectRoot -WindowStyle Hidden -PassThru

[pscustomobject]@{
  Pid = $process.Id
  Port = $Port
  Host = $BindHost
  Url = $url
} | ConvertTo-Json | Set-Content -LiteralPath $pidFile -Encoding ASCII

Write-Host "Server started at $url (PID $($process.Id))."
