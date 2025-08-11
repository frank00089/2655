# PowerShell script to clear Chrome cookies & cache for a fresh login
 
Write-Host "Closing Chrome..." -ForegroundColor Yellow
Get-Process chrome -ErrorAction SilentlyContinue | Stop-Process -Force
 
# Wait to ensure Chrome fully closes
Start-Sleep -Seconds 2
 
Write-Host "Clearing Chrome cookies & cache..." -ForegroundColor Cyan
$chromeProfile = "$env:LOCALAPPDATA\Google\Chrome\User Data\Default"
 
if (Test-Path $chromeProfile) {
    # Remove cache
    Remove-Item "$chromeProfile\Cache" -Recurse -Force -ErrorAction SilentlyContinue
    Remove-Item "$chromeProfile\Code Cache" -Recurse -Force -ErrorAction SilentlyContinue
    Remove-Item "$chromeProfile\GPUCache" -Recurse -Force -ErrorAction SilentlyContinue
    # Remove cookies and login data
    Remove-Item "$chromeProfile\Cookies" -Force -ErrorAction SilentlyContinue
    Remove-Item "$chromeProfile\Login Data" -Force -ErrorAction SilentlyContinue
    Remove-Item "$chromeProfile\Network\Cookies" -Force -ErrorAction SilentlyContinue
 
    Write-Host "Chrome cookies & cache cleared." -ForegroundColor Green
} else {
    Write-Host "Chrome profile not found." -ForegroundColor Red
}