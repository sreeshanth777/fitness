Write-Host "`n========================================" -ForegroundColor Green
Write-Host "  OPENING FITPULSE - FRESH START" -ForegroundColor Green
Write-Host "========================================`n" -ForegroundColor Green

Write-Host "Step 1: Closing all browser windows..." -ForegroundColor Yellow
Get-Process chrome,msedge,firefox -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 2

Write-Host "Step 2: Opening FitPulse in new browser..." -ForegroundColor Yellow
Start-Process "http://localhost:8080"
Start-Sleep -Seconds 3

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  IMPORTANT: CLEAR YOUR CACHE!" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Press these keys NOW:" -ForegroundColor Yellow
Write-Host "  Windows/Linux: Ctrl + Shift + R" -ForegroundColor White
Write-Host "  Mac: Cmd + Shift + R" -ForegroundColor White
Write-Host ""
Write-Host "Or use these steps:" -ForegroundColor Yellow
Write-Host "  1. Press F12 (open DevTools)" -ForegroundColor White
Write-Host "  2. Right-click the refresh button" -ForegroundColor White
Write-Host "  3. Select 'Empty Cache and Hard Reload'" -ForegroundColor White
Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  WHAT YOU SHOULD SEE:" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "  Browser Tab: 'FitPulse'" -ForegroundColor White
Write-Host "  Header: 'FitPulse' with logo" -ForegroundColor White
Write-Host "  Login Page: 'FitPulse'" -ForegroundColor White
Write-Host "  Footer: 'FitPulse v0.16.4.1'" -ForegroundColor White
Write-Host ""
Write-Host "If you still see 'SparkyFitness':" -ForegroundColor Red
Write-Host "  - Clear browser cache completely" -ForegroundColor Yellow
Write-Host "  - Use Incognito/Private mode" -ForegroundColor Yellow
Write-Host "  - Try a different browser" -ForegroundColor Yellow
Write-Host ""
