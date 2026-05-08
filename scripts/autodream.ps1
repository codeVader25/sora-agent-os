# autodream.ps1 — Runs nightly via Windows Task Scheduler
# Triggers SORA's overnight consolidation cycle (KAIROS autoDream pattern)
#
# Setup: edit $ProjectRoot below to point at your SORA project, then run install-autodream.ps1

$ProjectRoot = "C:\path\to\your\sora-project"   # <-- EDIT THIS
$ErrorActionPreference = "Continue"

$date = Get-Date -Format "yyyy-MM-dd"
$logDir = Join-Path $ProjectRoot "logs\autodream"
$logFile = Join-Path $logDir "autodream-$date.log"

# Ensure log dir exists
if (-not (Test-Path $logDir)) {
    New-Item -ItemType Directory -Path $logDir -Force | Out-Null
}

# Strip CLAUDECODE env var if present (causes issues with nested invocations)
Remove-Item Env:\CLAUDECODE -ErrorAction SilentlyContinue

Add-Content $logFile "===== autoDream started: $(Get-Date) ====="

# Working directory must be project root so CLAUDE.md is auto-loaded
Set-Location $ProjectRoot

# Run claude in headless mode with /dream slash command
# --allowedTools restricts to safe operations (no Bash to avoid shell escapes)
try {
    & claude -p "/dream" `
        --allowedTools "Read,Write,Edit,Glob,Grep" `
        --output-format text `
        2>&1 | Tee-Object -FilePath $logFile -Append
}
catch {
    Add-Content $logFile "ERROR: $_"
    Add-Content $logFile "Stack: $($_.ScriptStackTrace)"
}

Add-Content $logFile "===== autoDream completed: $(Get-Date) ====="

# Keep last 30 days of dream logs, prune older
Get-ChildItem $logDir -Filter "autodream-*.log" |
    Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-30) } |
    Remove-Item -Force -ErrorAction SilentlyContinue
