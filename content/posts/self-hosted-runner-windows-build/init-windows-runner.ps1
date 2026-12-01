<#
.SYNOPSIS
  Initialise a Windows PC as a GitHub Actions self-hosted runner for desktop-app builds.

.DESCRIPTION
  Generic example from the blog post "self-hosted-runner-windows-build".
  READ THE WHOLE SCRIPT BEFORE RUNNING IT. Run in a normal (non-admin) PowerShell 5.1+ window
  as the user who stays logged in on this PC.

  What it does:
    1. Checks prerequisites (Git/bash, VS Build Tools via vswhere) and reports what is missing.
    2. Downloads the actions runner zip and refuses to continue unless its SHA-256 matches
       the value YOU copy from the official release page.
    3. Registers the runner (the registration token is read as a secure prompt, never stored).
    4. Writes the runner .env (PATH with Git\bin, tool cache outside _work, optional proxy).
    5. Optionally pre-seeds Python into the tool cache from a python.org NuGet package,
       again only if its SHA-512 matches the value you supply.
    6. Registers a scheduled task that starts run.cmd at logon with NORMAL privileges.

  What it does NOT do:
    - It never installs or changes system Python, Node, or VS Build Tools.
    - It never changes power, sleep, auto-logon, page file or firewall settings
      (it only prints suggestions).
    - It never installs the runner as a Windows service.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\init-windows-runner.ps1 `
    -RepoUrl https://github.com/<owner>/<repo> -RunnerName build-01 -Labels build `
    -RunnerVersion 2.x.y -RunnerSha256 <sha256-from-release-page>
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory)][string]$RepoUrl,
  [Parameter(Mandatory)][string]$RunnerName,
  [string]$Labels = "build",
  [Parameter(Mandatory)][string]$RunnerVersion,
  [Parameter(Mandatory)][string]$RunnerSha256,
  [string]$RunnerDir = "C:\actions-runner",
  [string]$ToolCache = "C:\actions-runner-toolcache",
  [string]$Proxy = "",                 # e.g. http://127.0.0.1:<port>; empty = no proxy
  [string]$PythonVersion = "",         # e.g. 3.12.10; empty = skip pre-seeding
  [string]$PythonNupkgSha512 = "",     # required when PythonVersion is set
  [string]$TaskName = "CI runner"
)
$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

function Step($m) { Write-Host "`n== $m" -ForegroundColor Cyan }
function Warn($m) { Write-Host "WARN: $m" -ForegroundColor Yellow }

# --- 0. safety checks --------------------------------------------------------
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()
           ).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if ($isAdmin) {
  throw "Do not run this script as administrator. Elevated jobs let setup-python run the official installer for all users and can overwrite an existing Python on this PC."
}
if ($RepoUrl -notmatch '^https://github\.com/[^/]+/[^/]+/?$') { throw "RepoUrl must look like https://github.com/<owner>/<repo>" }
function Fetch($url, $out) {
  $p = @{ Uri = $url; OutFile = $out; UseBasicParsing = $true }
  if ($Proxy) { $p.Proxy = $Proxy }
  Invoke-WebRequest @p
}

# --- 1. prerequisites --------------------------------------------------------
Step "Checking prerequisites"
$gitBin = "C:\Program Files\Git\bin"
if (-not (Test-Path "$gitBin\bash.exe")) { Warn "Git for Windows not found at $gitBin (jobs using 'shell: bash' will fail)." }
$vswhere = "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe"
if (Test-Path $vswhere) {
  $vc = & $vswhere -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath
  if (-not $vc) { Warn "VS Build Tools found but the C++ workload (MSVC) is missing." } else { "MSVC: $vc" }
} else { Warn "VS Build Tools not installed. Install it yourself as admin (C++ workload + Windows SDK)." }
$os = Get-CimInstance Win32_OperatingSystem
"Free RAM: {0:N1} GB, free commit: {1:N1} GB" -f ($os.FreePhysicalMemory/1MB), ($os.FreeVirtualMemory/1MB)

# --- 2. download + verify runner --------------------------------------------
Step "Downloading actions runner $RunnerVersion"
New-Item -ItemType Directory -Force $RunnerDir | Out-Null
$zip = Join-Path $RunnerDir "runner.zip"
Fetch "https://github.com/actions/runner/releases/download/v$RunnerVersion/actions-runner-win-x64-$RunnerVersion.zip" $zip
$hash = (Get-FileHash $zip -Algorithm SHA256).Hash
if ($hash -ne $RunnerSha256.ToUpper()) { Remove-Item $zip; throw "SHA-256 mismatch: got $hash. Aborted." }
"SHA-256 OK"
Expand-Archive $zip -DestinationPath $RunnerDir -Force
Remove-Item $zip

# --- 3. register (token prompted, not stored) --------------------------------
Step "Registering runner"
Write-Host "Get a registration token (valid ~1 hour) from repo Settings > Actions > Runners > New runner,"
Write-Host "or on a trusted machine: gh api -X POST repos/<owner>/<repo>/actions/runners/registration-token --jq .token"
$sec = Read-Host "Registration token" -AsSecureString
$tok = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($sec))
Push-Location $RunnerDir
try {
  & .\config.cmd --url $RepoUrl --token $tok --name $RunnerName --labels $Labels --unattended --replace
  if ($LASTEXITCODE -ne 0) { throw "config.cmd failed ($LASTEXITCODE)" }
} finally { $tok = $null; Pop-Location }

# --- 4. runner .env ----------------------------------------------------------
Step "Writing $RunnerDir\.env (the Windows runner ignores .path)"
$path = @("$gitBin", "C:\Program Files\Git\usr\bin", $env:PATH) -join ";"
$envLines = @("PATH=$path", "RUNNER_TOOL_CACHE=$ToolCache")
if ($Proxy) { $envLines += @("HTTPS_PROXY=$Proxy", "HTTP_PROXY=$Proxy", "NO_PROXY=localhost,127.0.0.1,::1") }
Set-Content -Path (Join-Path $RunnerDir ".env") -Value $envLines -Encoding ASCII
New-Item -ItemType Directory -Force $ToolCache | Out-Null

# --- 5. optional Python pre-seed --------------------------------------------
if ($PythonVersion) {
  if (-not $PythonNupkgSha512) { throw "PythonNupkgSha512 is required when PythonVersion is set (copy it from nuget.org)." }
  Step "Pre-seeding Python $PythonVersion into the tool cache"
  $pkg = Join-Path $env:TEMP "python.$PythonVersion.nupkg"
  Fetch "https://api.nuget.org/v3-flatcontainer/python/$PythonVersion/python.$PythonVersion.nupkg" $pkg
  $h = (Get-FileHash $pkg -Algorithm SHA512).Hash
  $want = $PythonNupkgSha512
  if ($want -notmatch '^[0-9a-fA-F]{128}$') {   # nuget.org shows base64; convert
    $want = ([BitConverter]::ToString([Convert]::FromBase64String($want))) -replace '-', ''
  }
  if ($h -ne $want.ToUpper()) { Remove-Item $pkg; throw "Python package SHA-512 mismatch. Aborted." }
  $dest = Join-Path $ToolCache "Python\$PythonVersion\x64"
  $tmp = Join-Path $env:TEMP "py-$PythonVersion"
  Expand-Archive $pkg -DestinationPath $tmp -Force   # nupkg is a zip
  New-Item -ItemType Directory -Force $dest | Out-Null
  Copy-Item "$tmp\tools\*" $dest -Recurse -Force
  New-Item -ItemType File -Force "$dest.complete" | Out-Null
  & "$dest\python.exe" -c "import ctypes, ssl, venv; print('python ok')"
  Remove-Item $pkg, $tmp -Recurse -Force
}

# --- 6. scheduled task at logon, normal privileges --------------------------
Step "Registering scheduled task '$TaskName'"
$action  = New-ScheduledTaskAction -Execute (Join-Path $RunnerDir "run.cmd") -WorkingDirectory $RunnerDir
$trigger = New-ScheduledTaskTrigger -AtLogOn -User "$env:USERDOMAIN\$env:USERNAME"
$set     = New-ScheduledTaskSettingsSet -ExecutionTimeLimit ([TimeSpan]::Zero) -RestartCount 999 `
             -RestartInterval (New-TimeSpan -Minutes 1) -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries
$prin    = New-ScheduledTaskPrincipal -UserId "$env:USERDOMAIN\$env:USERNAME" -LogonType Interactive -RunLevel Limited
Register-ScheduledTask -TaskName $TaskName -Action $action -Trigger $trigger -Settings $set -Principal $prin -Force | Out-Null
Start-ScheduledTask -TaskName $TaskName
"Task started. Check the runner shows Idle in repo Settings > Actions > Runners."

# --- suggestions only (nothing changed) -------------------------------------
Step "Suggestions (NOT applied - decide yourself)"
@"
- Keep this user logged in; the runner only runs in a logged-on desktop session.
- To stop sleep on AC power (admin PowerShell):  powercfg /change standby-timeout-ac 0
- If a proxy is used, make sure the proxy client starts at logon.
- In workflows, skip GitHub cache upload on self-hosted runners (slow uplinks drop the runner).
- Use self-hosted runners only for PRIVATE repositories.
- Logs: $RunnerDir\_diag\Runner_*.log and Worker_*.log
"@
