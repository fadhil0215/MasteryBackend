$phpPath = "C:\laragon\bin\php\php-8.5\php.exe"
$composerPath = "C:\laragon\bin\composer\composer.phar"

Write-Host "🚀 Starting Laravel API Setup..." -ForegroundColor Green

# Step 1: Composer Require Sanctum
Write-Host "`n[1/5] Installing Laravel Sanctum..." -ForegroundColor Cyan
& $phpPath $composerPath require laravel/sanctum --no-interaction

# Step 2: Publish Sanctum
Write-Host "`n[2/5] Publishing Sanctum Service Provider..." -ForegroundColor Cyan
& $phpPath artisan vendor:publish --provider="Laravel\Sanctum\SanctumServiceProvider"

# Step 3: Run Migrations
Write-Host "`n[3/5] Running database migrations..." -ForegroundColor Cyan
& $phpPath artisan migrate --force

# Step 4: Link Storage
Write-Host "`n[4/5] Linking storage..." -ForegroundColor Cyan
& $phpPath artisan storage:link

# Step 5: Start Server
Write-Host "`n[5/5] Starting Laravel server..." -ForegroundColor Green
Write-Host "🌐 API will be available at http://127.0.0.1:8000" -ForegroundColor Yellow
& $phpPath artisan serve --host=127.0.0.1 --port=8000
