# Installs trading skills globally to ~/.claude/skills/
# Run from inside the cloned repo:
#   powershell -ExecutionPolicy Bypass -File install_skills.ps1

$skills = @(
    "sector-analyst",
    "breadth-chart-analyst",
    "us-stock-analysis",
    "market-breadth-analyzer",
    "theme-detector",
    "scenario-analyzer",
    "options-strategy-advisor"
)

$repoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$skillsSrc = Join-Path $repoDir "skills"
$dest = Join-Path $HOME ".claude\skills"

Write-Host "Installing trading skills to $dest ..." -ForegroundColor Cyan
New-Item -ItemType Directory -Force -Path $dest | Out-Null

foreach ($skill in $skills) {
    $src = Join-Path $skillsSrc $skill
    if (Test-Path $src) {
        Copy-Item -Recurse -Force $src $dest
        Write-Host "  OK  $skill" -ForegroundColor Green
    } else {
        Write-Host "  MISSING  $skill (source not found at $src)" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "Done. Restart Claude Code to load the new skills." -ForegroundColor Cyan
