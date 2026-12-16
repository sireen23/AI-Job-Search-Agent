
Set-Location (Join-Path $PSScriptRoot "..")

$today = Get-Date -Format "yyyy-MM-dd"
$reportPath = "reports/weekly/$today.md"

if (Test-Path $reportPath) {
    Write-Host "Today's weekly report already exists. Skipping."
    exit 0
}

$prompt = @'
Execute the weekly analysis using $skill-gap-analysis.

Follow AGENTS.md.
Analyze the last 7 days of skill gap history.

You are authorized to save the weekly skills report
using templates/weekly-skills-report.md.

Do not overwrite existing reports.
Do not modify the profile or history.
Do not modify any other files.
Do not perform web searches.
'@

codex exec `
    --model gpt-6.2-sol `
    --sandbox workspace-write `
    -c 'approval_policy="never"' `
    -c 'web_search="disabled"' `
    $prompt

exit $LASTEXITCODE
