param([switch]$Test)
# Navigate to the project root
Set-Location (Join-Path $PSScriptRoot "..")

$today = Get-Date -Format "yyyy-MM-dd"
$reportPath = "reports/$today.md"

if ((-not $Test) -and (Test-Path $reportPath)) {
    Write-Host "Today's report already exists. Skipping."
    exit 0
}

# Define the daily task
$prompt = @'
Execute the complete daily workflow using
$job-search and $job-matching.

Follow AGENTS.md and all context files.

You are authorized to:
- Save today's daily report.
- Update data/seen_jobs.json.
- Update data/skills_history.json.

Do not overwrite existing reports.
Validate all saved files.
Do not modify other project files.
'@

$sandbox = "workspace-write"

if ($Test) {
    $sandbox = "read-only"
    $prompt = "Use live web search to find one junior developer job in Israel. Return its title, company and URL. Report if live search is unavailable. Do not modify any files."
}

# Execute Codex
codex exec `
    --model gpt-6.2-sol `
    --sandbox $sandbox `
    -c 'approval_policy="never"' `
    -c 'web_search="live"' `
    $prompt

exit $LASTEXITCODE
