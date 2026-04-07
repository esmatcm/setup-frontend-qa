$skillDir = "$env:USERPROFILE\.claude\skills\setup-frontend-qa"
if (!(Test-Path $skillDir)) { New-Item -ItemType Directory -Path $skillDir -Force | Out-Null }
Copy-Item -Path "$PSScriptRoot\SKILL.md" -Destination "$skillDir\SKILL.md" -Force
Write-Host ""
Write-Host "Installed: $skillDir\SKILL.md" -ForegroundColor Green
Write-Host ""
Write-Host "Usage: Open Claude Code in any frontend project and type:" -ForegroundColor Cyan
Write-Host "  /setup-frontend-qa" -ForegroundColor Yellow
Write-Host ""
Write-Host "This will install and configure:" -ForegroundColor Cyan
Write-Host "  - Playwright browser automation"
Write-Host "  - AI visual testing (8 sub-agents)"
Write-Host "  - Auto-trigger on frontend file changes"
Write-Host "  - Closed-loop: code -> test -> AI validate -> auto-fix -> re-test"
Write-Host ""
