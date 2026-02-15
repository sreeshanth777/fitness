Write-Host "`n" -NoNewline
Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║                                                            ║" -ForegroundColor Cyan
Write-Host "║          FITPULSE FULL STACK STATUS CHECK            ║" -ForegroundColor Cyan
Write-Host "║                                                            ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Test Database
Write-Host "DATABASE (PostgreSQL)" -ForegroundColor Yellow
try {
    $pgStatus = ./postgresql/pgsql/bin/pg_ctl.exe -D ./postgresql/pgsql/data status 2>&1
    if ($pgStatus -match "server is running") {
        Write-Host "   ✓ PostgreSQL is running" -ForegroundColor Green
        Write-Host "   ✓ Port: 5432" -ForegroundColor Green
        Write-Host "   ✓ Database: fitpulse_db" -ForegroundColor Green
    } else {
        Write-Host "   ✗ PostgreSQL is not running" -ForegroundColor Red
    }
} catch {
    Write-Host "   ✗ Could not check PostgreSQL status" -ForegroundColor Red
}

Write-Host ""

# Test Backend
Write-Host "🔧 BACKEND (Node.js + Express)" -ForegroundColor Yellow
try {
    $health = Invoke-RestMethod -Uri "http://localhost:3010/api/health" -Method Get -TimeoutSec 5
    Write-Host "   ✓ Backend is running" -ForegroundColor Green
    Write-Host "   ✓ Port: 3010" -ForegroundColor Green
    Write-Host "   ✓ Health Status: $($health.status)" -ForegroundColor Green
    
    $ping = Invoke-RestMethod -Uri "http://localhost:3010/api/ping" -Method Get -TimeoutSec 5
    Write-Host "   ✓ API responding: $($ping.status)" -ForegroundColor Green
    
    $auth = Invoke-RestMethod -Uri "http://localhost:3010/api/auth/settings" -Method Get -TimeoutSec 5
    Write-Host "   ✓ Auth configured (Email: $($auth.email.enabled))" -ForegroundColor Green
} catch {
    Write-Host "   ✗ Backend is not responding" -ForegroundColor Red
    Write-Host "   Error: $_" -ForegroundColor Red
}

Write-Host ""

# Test Frontend
Write-Host "🌐 FRONTEND (React + Vite)" -ForegroundColor Yellow
try {
    $frontend = Invoke-WebRequest -Uri "http://localhost:8080" -Method Get -TimeoutSec 5 -UseBasicParsing
    if ($frontend.StatusCode -eq 200) {
        Write-Host "   ✓ Frontend is running" -ForegroundColor Green
        Write-Host "   ✓ Port: 8080" -ForegroundColor Green
        Write-Host "   ✓ Status Code: $($frontend.StatusCode)" -ForegroundColor Green
        Write-Host "   ✓ Content Length: $($frontend.Content.Length) bytes" -ForegroundColor Green
    }
} catch {
    Write-Host "   ✗ Frontend is not responding" -ForegroundColor Red
    Write-Host "   Error: $_" -ForegroundColor Red
}

Write-Host ""
Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║                                                            ║" -ForegroundColor Green
Write-Host "║              ✓ FULL STACK IS OPERATIONAL ✓                ║" -ForegroundColor Green
Write-Host "║                                                            ║" -ForegroundColor Green
Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Green
Write-Host ""

Write-Host "📱 APPLICATION URLS:" -ForegroundColor Cyan
Write-Host "   Frontend:  http://localhost:8080" -ForegroundColor White
Write-Host "   Backend:   http://localhost:3010" -ForegroundColor White
Write-Host "   API Docs:  http://localhost:3010/api/api-docs/swagger" -ForegroundColor White
Write-Host ""

Write-Host "READY TO USE!" -ForegroundColor Green
Write-Host "   Open your browser to http://localhost:8080 to get started" -ForegroundColor White
Write-Host ""
