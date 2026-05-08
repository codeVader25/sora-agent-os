# install-autodream.ps1 — Run ONCE as administrator to register the autoDream scheduled task
#
# Setup: edit $ProjectRoot in autodream.ps1 first, then:
#   1. Open PowerShell as Administrator
#   2. cd <your-project>\scripts
#   3. powershell -ExecutionPolicy Bypass -File .\install-autodream.ps1

$taskName = "SORA-autoDream"
$scriptPath = Join-Path $PSScriptRoot "autodream.ps1"

if (-not (Test-Path $scriptPath)) {
    Write-Error "autodream.ps1 not found at $scriptPath. Aborting."
    exit 1
}

# If task already exists, unregister and reinstall
$existing = Get-ScheduledTask -TaskName $taskName -ErrorAction SilentlyContinue
if ($existing) {
    Write-Host "Existing task found. Removing..."
    Unregister-ScheduledTask -TaskName $taskName -Confirm:$false
}

$action = New-ScheduledTaskAction `
    -Execute "powershell.exe" `
    -Argument "-NoProfile -ExecutionPolicy Bypass -File `"$scriptPath`""

$trigger = New-ScheduledTaskTrigger -Daily -At 3am

$settings = New-ScheduledTaskSettingsSet `
    -StartWhenAvailable `
    -AllowStartIfOnBatteries `
    -DontStopIfGoingOnBatteries `
    -WakeToRun `
    -ExecutionTimeLimit (New-TimeSpan -Minutes 30) `
    -RestartCount 2 `
    -RestartInterval (New-TimeSpan -Minutes 5)

$principal = New-ScheduledTaskPrincipal `
    -UserId $env:USERNAME `
    -LogonType S4U `
    -RunLevel Highest

Register-ScheduledTask `
    -TaskName $taskName `
    -Action $action `
    -Trigger $trigger `
    -Settings $settings `
    -Principal $principal `
    -Description "SORA autoDream — nightly KAIROS-pattern consolidation cycle. Runs claude -p '/dream' to read last 24h, update state files, and draft tomorrow's standup." `
    -Force

Write-Host ""
Write-Host "SUCCESS — SORA-autoDream registered." -ForegroundColor Green
Write-Host "Next run: 3:00 AM tomorrow."
Write-Host ""
Write-Host "Test manually now:"
Write-Host "  Start-ScheduledTask -TaskName 'SORA-autoDream'"
Write-Host ""
Write-Host "Check logs:"
Write-Host "  ls .\logs\autodream\"
Write-Host ""
Write-Host "Remove later:"
Write-Host "  Unregister-ScheduledTask -TaskName 'SORA-autoDream' -Confirm:`$false"
