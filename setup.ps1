# setup.ps1
# One-time setup script for OpenClaw local chatbot
# Run this script AFTER installing Ollama manually from https://ollama.com/download
#
# Usage:
#   powershell -ExecutionPolicy Bypass -File "d:\Develop\openclaw\setup.ps1"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  OpenClaw Local Chatbot Setup Script  " -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: Ensure npm global bin is in PATH (persistent)
$npmGlobalBin = "$env:APPDATA\npm"
$currentUserPath = [Environment]::GetEnvironmentVariable("Path", "User")

if ($currentUserPath -notlike "*$npmGlobalBin*") {
    Write-Host "[1/5] Adding npm global bin to user PATH..." -ForegroundColor Yellow
    [Environment]::SetEnvironmentVariable("Path", "$npmGlobalBin;$currentUserPath", "User")
    $env:Path = "$npmGlobalBin;$env:Path"
    Write-Host "  -> Added: $npmGlobalBin" -ForegroundColor Green
} else {
    Write-Host "[1/5] npm global bin already in PATH." -ForegroundColor Green
}

# Step 2: Verify OpenClaw
Write-Host ""
Write-Host "[2/5] Verifying OpenClaw..." -ForegroundColor Yellow
try {
    $version = & openclaw --version 2>&1
    Write-Host "  -> OpenClaw $version installed." -ForegroundColor Green
} catch {
    Write-Host "  -> ERROR: OpenClaw not found. Run: npm install -g openclaw@latest" -ForegroundColor Red
    exit 1
}

# Step 3: Verify Ollama
Write-Host ""
Write-Host "[3/5] Verifying Ollama..." -ForegroundColor Yellow
try {
    $ollamaVersion = & ollama --version 2>&1
    Write-Host "  -> Ollama installed: $ollamaVersion" -ForegroundColor Green
} catch {
    Write-Host "  -> ERROR: Ollama not found." -ForegroundColor Red
    Write-Host "  -> Download from: https://ollama.com/download" -ForegroundColor Yellow
    Write-Host "  -> After installing, re-run this script." -ForegroundColor Yellow
    exit 1
}

# Step 4: Pull llama3.1:8b model
Write-Host ""
Write-Host "[4/5] Pulling llama3.1:8b model (this may take a while)..." -ForegroundColor Yellow
& ollama pull llama3.1:8b
if ($LASTEXITCODE -eq 0) {
    Write-Host "  -> Model llama3.1:8b ready." -ForegroundColor Green
} else {
    Write-Host "  -> ERROR: Failed to pull model." -ForegroundColor Red
    exit 1
}

# Step 5: Copy skills to OpenClaw home directory
Write-Host ""
Write-Host "[5/5] Copying skills to OpenClaw directory..." -ForegroundColor Yellow

$openclawSkillsDir = "$env:USERPROFILE\.openclaw\skills"

# Copy daily-news-vn skill
$sourceNews = "d:\Develop\openclaw\skills\daily-news-vn"
$destNews = "$openclawSkillsDir\daily-news-vn"
if (!(Test-Path $destNews)) {
    New-Item -ItemType Directory -Path $destNews -Force | Out-Null
}
Copy-Item "$sourceNews\SKILL.md" "$destNews\SKILL.md" -Force
Write-Host "  -> Copied: daily-news-vn skill" -ForegroundColor Green

# Copy personality skill
$sourcePersonality = "d:\Develop\openclaw\skills\personality"
$destPersonality = "$openclawSkillsDir\personality"
if (!(Test-Path $destPersonality)) {
    New-Item -ItemType Directory -Path $destPersonality -Force | Out-Null
}
Copy-Item "$sourcePersonality\SKILL.md" "$destPersonality\SKILL.md" -Force
Write-Host "  -> Copied: personality skill" -ForegroundColor Green

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Setup Complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "  1. Create a Telegram bot via @BotFather on Telegram" -ForegroundColor White
Write-Host "  2. Copy the bot token" -ForegroundColor White
Write-Host "  3. Run: openclaw onboard --install-daemon" -ForegroundColor White
Write-Host "  4. Configure Telegram in openclaw config" -ForegroundColor White
Write-Host "  5. Start the gateway: openclaw gateway" -ForegroundColor White
Write-Host ""
