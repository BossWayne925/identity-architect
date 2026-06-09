# save-memory.ps1
# Promotes the session summary from memory_staging.md into memory.md.
# Run this at the end of every coaching session.

$root = Split-Path $PSScriptRoot -Parent
$stagingPath = "$root\memory_staging.md"
$memoryPath = "$root\memory.md"

# Check staging file exists and has content
if (-not (Test-Path $stagingPath)) {
    Write-Host "No memory_staging.md found. Ask the coach to write a session summary first." -ForegroundColor Yellow
    exit 1
}

$staging = Get-Content $stagingPath -Raw
$sessionBlock = $staging -replace "(?s)^.*?(?=## Session)", "" # Extract from "## Session" onwards

if (-not ($sessionBlock -match "## Session")) {
    Write-Host "memory_staging.md has no session summary yet." -ForegroundColor Yellow
    Write-Host "Ask the coach: 'Write a session summary to memory_staging.md'" -ForegroundColor Yellow
    exit 1
}

# Show the staging content for review
Write-Host ""
Write-Host "=== SESSION SUMMARY TO SAVE ===" -ForegroundColor Cyan
Write-Host $sessionBlock.Trim()
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

$confirm = Read-Host "Save this session to memory.md? (y/n)"
if ($confirm -ne "y") {
    Write-Host "Cancelled. memory.md unchanged." -ForegroundColor Yellow
    exit 0
}

# Read current memory.md
$memory = Get-Content $memoryPath -Raw

# Extract the "Last Session" block and move it to history
$lastSessionMatch = [regex]::Match($memory, "(?s)## Last Session\r?\n(.*?)(?=\r?\n---|\r?\n## Session History)")
$oldLastSession = if ($lastSessionMatch.Success) { $lastSessionMatch.Value } else { "" }

# Build new "Last Session" from staging
$date = Get-Date -Format "yyyy-MM-dd HH:mm"
$newLastSession = $sessionBlock.Trim() -replace "## Session .*", "## Last Session`n**Saved:** $date"

# Build new history entry
$historyEntry = $sessionBlock.Trim()

# Replace Last Session in memory.md
$newMemory = $memory -replace "(?s)## Last Session.*?(?=\r?\n---|\r?\n## Session History)", "$newLastSession`n"

# Append to history
$newMemory = $newMemory -replace "## Session History\r?\n", "## Session History`n`n$historyEntry`n`n"

# Write updated memory.md
Set-Content $memoryPath -Value $newMemory -NoNewline

# Clear staging file
$stagingTemplate = @"
# Memory Staging

This file is written by the coach at the end of each session.
Run ``scripts/save-memory.ps1`` to promote this to ``memory.md``.

---

<!-- Coach writes session summary here at session close. -->
"@
Set-Content $stagingPath -Value $stagingTemplate

Write-Host ""
Write-Host "Session saved to memory.md" -ForegroundColor Green
Write-Host "memory_staging.md cleared and ready for next session." -ForegroundColor Green
Write-Host ""
Write-Host "Total sessions tracked in memory.md" -ForegroundColor Cyan
$sessionCount = ([regex]::Matches($newMemory, "## Session \d{4}")).Count
Write-Host "Sessions in history: $sessionCount" -ForegroundColor Cyan
