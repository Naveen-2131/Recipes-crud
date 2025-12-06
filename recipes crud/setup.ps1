# Recipe App Setup and Start Script

Write-Host "🍳 Recipe CRUD Application Setup" -ForegroundColor Green
Write-Host "=================================" -ForegroundColor Green
Write-Host ""

# Check if .env exists
if (-Not (Test-Path ".env")) {
    Write-Host "⚠️  .env file not found. Creating from .env.example..." -ForegroundColor Yellow
    Copy-Item ".env.example" ".env"
    Write-Host "✅ .env file created successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "📝 IMPORTANT: Please update the .env file with your MongoDB connection string:" -ForegroundColor Cyan
    Write-Host "   - For local MongoDB: mongodb://localhost:27017/recipe-app" -ForegroundColor White
    Write-Host "   - For MongoDB Atlas: mongodb+srv://<username>:<password>@cluster.mongodb.net/recipe-app" -ForegroundColor White
    Write-Host ""
    
    # Ask user if they want to continue
    $continue = Read-Host "Do you want to start the server now? (y/n)"
    if ($continue -ne "y") {
        Write-Host "Setup complete. Run 'npm run dev' when ready to start the server." -ForegroundColor Yellow
        exit
    }
}
else {
    Write-Host "✅ .env file found!" -ForegroundColor Green
}

Write-Host ""
Write-Host "🚀 Starting development server..." -ForegroundColor Green
Write-Host ""

# Start the server
npm run dev
