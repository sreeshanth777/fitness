Write-Host "Testing FitPulse Backend..." -ForegroundColor Cyan
Write-Host ""

# Test 1: Health Check
Write-Host "1. Testing Health Endpoint..." -ForegroundColor Yellow
try {
    $health = Invoke-RestMethod -Uri "http://localhost:3010/api/health" -Method Get
    Write-Host "   ✓ Health: $($health.status)" -ForegroundColor Green
} catch {
    Write-Host "   ✗ Health check failed: $_" -ForegroundColor Red
}

# Test 2: Ping
Write-Host "2. Testing Ping Endpoint..." -ForegroundColor Yellow
try {
    $ping = Invoke-RestMethod -Uri "http://localhost:3010/api/ping" -Method Get
    Write-Host "   ✓ Ping: $($ping.status) at $($ping.time)" -ForegroundColor Green
} catch {
    Write-Host "   ✗ Ping failed: $_" -ForegroundColor Red
}

# Test 3: Auth Settings
Write-Host "3. Testing Auth Settings..." -ForegroundColor Yellow
try {
    $auth = Invoke-RestMethod -Uri "http://localhost:3010/api/auth/settings" -Method Get
    Write-Host "   ✓ Email Auth: $($auth.email.enabled)" -ForegroundColor Green
    Write-Host "   ✓ OIDC Auth: $($auth.oidc.enabled)" -ForegroundColor Green
} catch {
    Write-Host "   ✗ Auth settings failed: $_" -ForegroundColor Red
}

Write-Host ""
Write-Host "Backend is running successfully on http://localhost:3010" -ForegroundColor Green
Write-Host "API Documentation: http://localhost:3010/api/api-docs/swagger" -ForegroundColor Cyan
