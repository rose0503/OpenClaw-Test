# daily-news.ps1
# Automated daily news briefing script for OpenClaw
# Scheduled via Windows Task Scheduler to run every morning
#
# Usage:
#   powershell -ExecutionPolicy Bypass -File "d:\Develop\openclaw\daily-news.ps1"

# Ensure npm global bin is in PATH
$env:Path = "$env:APPDATA\npm;$env:Path"

$message = @"
Hãy tổng hợp bản tin hàng ngày cho tôi. Sử dụng skill daily-news-vn:
- Giá vàng SJC hôm nay (mua/bán)
- Giá Bitcoin hiện tại (USD, biến động 24h)
- 3-5 tin nổi bật trong nước (Việt Nam)
- 3-5 tin quốc tế quan trọng
- Tin tức mới nhất về ReactJS, NextJS, TanStack
Trả lời bằng tiếng Việt, format theo mẫu bản tin.
"@

Write-Host "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] Sending daily news request..."

try {
    openclaw agent --message $message --thinking high
    Write-Host "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] Daily news sent successfully."
} catch {
    Write-Host "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] ERROR: Failed to send daily news."
    Write-Host $_.Exception.Message
    exit 1
}
