# Disaster Management System - Git Repository Setup Script
# Run this script after installing Git on your system

Write-Host "🔧 Setting up Git repository for Disaster Management System..." -ForegroundColor Green

# Check if Git is installed
try {
    $gitVersion = git --version
    Write-Host "✅ Git is installed: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Git is not installed or not in PATH" -ForegroundColor Red
    Write-Host "Please install Git from: https://git-scm.com/download/windows" -ForegroundColor Yellow
    Write-Host "Then rerun this script." -ForegroundColor Yellow
    exit 1
}

# Initialize Git repository
Write-Host "📁 Initializing Git repository..." -ForegroundColor Cyan
git init

# Set up initial Git configuration (optional - user can change these)
Write-Host "⚙️  Setting up Git configuration..." -ForegroundColor Cyan
Write-Host "Enter your Git username (or press Enter to skip):" -ForegroundColor Yellow
$username = Read-Host
if ($username) {
    git config user.name "$username"
}

Write-Host "Enter your Git email (or press Enter to skip):" -ForegroundColor Yellow
$email = Read-Host
if ($email) {
    git config user.email "$email"
}

# Add all files to staging
Write-Host "📦 Adding all files to Git..." -ForegroundColor Cyan
git add .

# Create initial commit
Write-Host "💾 Creating initial commit..." -ForegroundColor Cyan
git commit -m "Initial commit: Disaster Management System

- Mobile app foundation (React Native)
- Web dashboard foundation (React)
- Backend API server (Node.js/Express)
- Database schema and models (MongoDB)
- Real-time WebSocket communication
- Authentication and security
- Documentation and deployment guides"

Write-Host "🎉 Git repository setup complete!" -ForegroundColor Green
Write-Host ""
Write-Host "📋 Next steps:" -ForegroundColor Cyan
Write-Host "1. Create a repository on GitHub/GitLab" -ForegroundColor White
Write-Host "2. Add remote origin: git remote add origin <your-repo-url>" -ForegroundColor White
Write-Host "3. Push to remote: git push -u origin main" -ForegroundColor White
Write-Host ""
Write-Host "🔗 Useful Git commands:" -ForegroundColor Cyan
Write-Host "  git status          - Check repository status" -ForegroundColor White
Write-Host "  git add .           - Stage all changes" -ForegroundColor White
Write-Host "  git commit -m 'msg' - Commit changes" -ForegroundColor White
Write-Host "  git push            - Push to remote repository" -ForegroundColor White
Write-Host "  git pull            - Pull from remote repository" -ForegroundColor White
Write-Host ""
Write-Host "📖 Repository structure:" -ForegroundColor Cyan
Write-Host "  backend/           - Node.js API server" -ForegroundColor White
Write-Host "  web-dashboard/     - React web application" -ForegroundColor White
Write-Host "  mobile-app/        - React Native mobile app" -ForegroundColor White
Write-Host "  docs/              - Project documentation" -ForegroundColor White
Write-Host "  assets/            - Shared resources" -ForegroundColor White