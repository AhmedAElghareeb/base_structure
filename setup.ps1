# setup.ps1
# Run this ONCE to make create_feature.sh executable
# After that you can use: ./create_feature.sh <feature_name> inside Git Bash

$gitBash = "C:\Program Files\Git\bin\bash.exe"

if (-Not (Test-Path $gitBash)) {
    Write-Host "❌ Git Bash not found at: $gitBash" -ForegroundColor Red
    Write-Host "   Install Git from https://git-scm.com/download/win" -ForegroundColor Yellow
    exit 1
}

Write-Host "✅ Git Bash found." -ForegroundColor Green
& $gitBash -c "chmod +x create_feature.sh"
Write-Host "✅ create_feature.sh is now executable." -ForegroundColor Green
Write-Host ""
Write-Host "👉 Now open Git Bash in this folder and run:" -ForegroundColor Cyan
Write-Host "   ./create_feature.sh feature_name" -ForegroundColor White