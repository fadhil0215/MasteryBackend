# Laravel API Server Setup & Run Script

cd c:\laragon\www\MK3-Mastery

Write-Host "Starting MK3-Mastery Laravel API Server..." -ForegroundColor Cyan

# Set Environment Variables
$env:DB_CONNECTION = 'mysql'
$env:DB_HOST = '127.0.0.1'
$env:DB_PORT = '3306'
$env:DB_DATABASE = 'db_toko_online'
$env:DB_USERNAME = 'root'
$env:DB_PASSWORD = ''
$env:APP_ENV = 'local'
$env:APP_DEBUG = 'true'

Write-Host "Database: MySQL db_toko_online" -ForegroundColor Green

# Clear Caches
& "C:\laragon\bin\php\php-8.5\php.exe" artisan config:clear 2>&1 | Out-Null
Remove-Item -Path "bootstrap/cache/*" -Force -ErrorAction SilentlyContinue

Write-Host "Caches cleared" -ForegroundColor Green
Write-Host "Starting server on http://127.0.0.1:8000" -ForegroundColor Cyan
Write-Host ""

& "C:\laragon\bin\php\php-8.5\php.exe" artisan serve --host=127.0.0.1 --port=8000
