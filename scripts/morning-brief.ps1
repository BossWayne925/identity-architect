# morning-brief.ps1
# Runs at session start via Claude Code startup hook.
# Reads context files and outputs a brief for the coach to use in the morning greeting.

$root = Split-Path $PSScriptRoot -Parent
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

function Read-FileIfExists($path) {
    if (Test-Path $path) { return Get-Content $path -Raw -Encoding UTF8 }
    return $null
}

# Check intake mode: goals.md has no goal defined yet
$goals = Read-FileIfExists "$root\goals.md"
$isIntakeMode = ($null -eq $goals) -or ($goals -match "Not yet configured")

if ($isIntakeMode) {
    Write-Output "=== COACH CONTEXT: INTAKE MODE ==="
    Write-Output "This is the first session. goals.md has no goal defined."
    Write-Output "Run the intake session from intake/flow.md instead of the morning greeting."
    Write-Output "Do NOT display affirmations yet -- they have not been created."

    $profile = Read-FileIfExists "$root\profile.md"
    $profileLines = if ($profile) { ($profile -split "`n" | Where-Object { $_ -match "^\S" -and $_ -notmatch "^#" -and $_ -notmatch "^>" -and $_ -notmatch "^\*" }).Count } else { 0 }
    if ($profileLines -lt 10) {
        Write-Output ""
        Write-Output "NOTE: profile.md appears unfilled."
        Write-Output "Recommend asking the user to complete profile.md before or after intake."
        Write-Output "Tell them: Before our first full session, fill out profile.md -- it becomes the engine I run on."
    }
    exit 0
}

Write-Output "=== MORNING BRIEF ==="
Write-Output "Date: $(Get-Date -Format 'dddd, MMMM d, yyyy')"
Write-Output ""

# Drift detection
$journalDir = "$root\journal"
$daysSinceLastSession = $null
$latestJournal = $null

if (Test-Path $journalDir) {
    $latestJournal = Get-ChildItem $journalDir -Filter "????-??-??.md" | Sort-Object Name -Descending | Select-Object -First 1
    if ($latestJournal) {
        try {
            $lastDate = [datetime]::ParseExact($latestJournal.BaseName, "yyyy-MM-dd", $null)
            $daysSinceLastSession = ([datetime]::Today - $lastDate).Days
        } catch {}
    }
}

if ($null -ne $daysSinceLastSession -and $daysSinceLastSession -ge 3) {
    Write-Output "--- DRIFT ALERT ---"
    Write-Output "Days since last session: $daysSinceLastSession"
    Write-Output "COACH: The user has been absent for $daysSinceLastSession days. Do NOT let this slide."
    Write-Output "Open with this question (adapt wording): You have been gone $daysSinceLastSession days. Before we do anything else -- what story are you telling yourself about that?"
    Write-Output "Apply Rule 8 (Drift Intervention) before anything else."
    Write-Output ""
} elseif ($null -ne $daysSinceLastSession -and $daysSinceLastSession -eq 2) {
    Write-Output "--- HEADS UP ---"
    Write-Output "Days since last session: 2. Watch for drift emerging."
    Write-Output ""
}

# Last session memory
$memory = Read-FileIfExists "$root\memory.md"
if ($memory) {
    Write-Output "--- LAST SESSION ---"
    if ($memory -match "(?s)## Last Session\r?\n(.*?)(?=\r?\n---|\r?\n## Session History)") {
        Write-Output $matches[1].Trim()
    }
    Write-Output ""
}

# Affirmations
$affirmations = Read-FileIfExists "$root\affirmations.md"
if ($affirmations) {
    $affirmationLines = $affirmations -split "`n" | Where-Object { $_ -match "^\d+\." }
    if ($affirmationLines.Count -gt 0) {
        Write-Output "--- AFFIRMATIONS ---"
        $affirmationLines | ForEach-Object { Write-Output $_.Trim() }
        Write-Output ""
    }
}

# Active habits — extract all table data rows from the Building section
$habits = Read-FileIfExists "$root\habits.md"
if ($habits) {
    Write-Output "--- ACTIVE HABITS ---"
    $inBuilding = $false
    $tableStarted = $false
    foreach ($line in ($habits -split "`n")) {
        $trimmed = $line.Trim()
        if ($trimmed -eq "## Building") { $inBuilding = $true; continue }
        if ($inBuilding -and $trimmed -match "^## ") { break }
        if ($inBuilding -and $trimmed -match "^\|") {
            if ($trimmed -match "^\|[-\s|]+\|") { $tableStarted = $true; continue }  # separator row
            if (-not $tableStarted) { continue }  # header row
            Write-Output $trimmed
        }
    }
    Write-Output ""
}

# Latest journal entry
if ($latestJournal) {
    Write-Output "--- LAST JOURNAL ENTRY ($($latestJournal.BaseName)) ---"
    $journalLines = (Get-Content $latestJournal.FullName | Select-Object -Last 12)
    $journalLines | ForEach-Object { Write-Output $_ }
    Write-Output ""
}

# Sunday weekly review nudge
if ((Get-Date).DayOfWeek -eq "Sunday") {
    Write-Output "--- WEEKLY REVIEW NUDGE ---"
    Write-Output "Today is Sunday. Suggest running the weekly review."
    Write-Output "Tell the user: Today is a good day for your weekly review. Run scripts/weekly-review.ps1 when you are ready."
    Write-Output ""
}

Write-Output "=== END BRIEF ==="
Write-Output "Deliver the morning greeting now. Be direct. No pleasantries."
Write-Output "Open with the affirmations above. Reference the last session. Ask for the first vote report of the day."
Write-Output "If a drift alert was flagged above, lead with the drift intervention before anything else."
