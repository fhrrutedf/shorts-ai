# PowerShell Script for Complete Rebranding
# Run this in D:\OpenShorts

param(
    [string]$NewName = "ViralClipAI",
    [string]$NewRepo = "https://github.com/YOUR_USERNAME/ViralClipAI"
)

$OldName = "OpenShorts"
$OldLower = "openshorts"
$OldRepo = "mutonby/openshorts"

Write-Host "=== Starting Rebranding ===" -ForegroundColor Green
Write-Host "From: $OldName" -ForegroundColor Yellow
Write-Host "To: $NewName" -ForegroundColor Green
Write-Host ""

# Function to replace text in files
function Replace-InFiles {
    param($Pattern, $Replacement, $FilePattern)
    
    Get-ChildItem -Recurse -File | Where-Object { 
        $_.Extension -match '\.(jsx?|tsx?|py|md|json|html|css|yml|yaml|txt|ps1)$' 
    } | ForEach-Object {
        try {
            $content = Get-Content $_.FullName -Raw -ErrorAction SilentlyContinue
            if ($content -match $Pattern) {
                $newContent = $content -replace $Pattern, $Replacement
                Set-Content -Path $_.FullName -Value $newContent -NoNewline -Encoding UTF8
                Write-Host "✓ Updated: $($_.FullName)" -ForegroundColor Green
            }
        } catch {
            Write-Host "✗ Error: $($_.FullName) - $($_.Exception.Message)" -ForegroundColor Red
        }
    }
}

# 1. Replace project names
Write-Host "`n[1/6] Replacing project names..." -ForegroundColor Cyan
Replace-InFiles $OldName $NewName
Replace-InFiles $OldLower $NewName.ToLower()

# 2. Replace GitHub links
Write-Host "`n[2/6] Replacing GitHub links..." -ForegroundColor Cyan
Replace-InFiles $OldRepo "YOUR_USERNAME/$($NewName)"
Replace-InFiles "github.com/mutonby" "github.com/YOUR_USERNAME"

# 3. Update package.json files
Write-Host "`n[3/6] Updating package.json..." -ForegroundColor Cyan
$packageFiles = @(
    ".\dashboard\package.json",
    ".\package.json"
)

foreach ($file in $packageFiles) {
    if (Test-Path $file) {
        $json = Get-Content $file -Raw | ConvertFrom-Json
        $json.name = $NewName.ToLower() -replace "ai", "-ai"
        if ($json.description) {
            $json.description = $json.description -replace $OldName, $NewName
        }
        if ($json.repository -and $json.repository.url) {
            $json.repository.url = "https://github.com/YOUR_USERNAME/$NewName"
        }
        $json | ConvertTo-Json -Depth 10 | Set-Content $file
        Write-Host "✓ Updated: $file" -ForegroundColor Green
    }
}

# 4. Rename main folders
Write-Host "`n[4/6] Renaming folders..." -ForegroundColor Cyan
try {
    if (Test-Path ".\openshorts") {
        Rename-Item -Path ".\openshorts" -NewName $NewName.ToLower() -ErrorAction SilentlyContinue
        Write-Host "✓ Renamed openshorts → $($NewName.ToLower())" -ForegroundColor Green
    }
} catch {
    Write-Host "✗ Could not rename openshorts folder (may be in use)" -ForegroundColor Yellow
}

# 5. Update README
Write-Host "`n[5/6] Creating new README..." -ForegroundColor Cyan
$readmeContent = @"
# 🎬 $NewName

**AI-Powered Video Clip Generator**

Transform long videos into viral short clips with AI.

## ✨ Features
- 🤖 AI Video Analysis
- ✂️ Smart Trim & Edit
- 🎬 Auto B-Roll Insertion
- 🎨 Brand Kit Management
- 🌐 Multi-language Support (Arabic + English)
- 📝 Auto Captions (10+ styles)
- 🔊 Audio Enhancement
- 👁️ Eye Contact Correction

## 🚀 Quick Start

### Prerequisites
- Python 3.11+
- Node.js 18+
- FFmpeg

### Installation

```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/$NewName.git
cd $NewName

# Setup Backend
cd openshorts
python -m venv venv
.\venv\Scripts\Activate.ps1
pip install -r requirements.txt

# Setup Frontend
cd dashboard
npm install
```

### Running Locally

```bash
# Terminal 1 - Backend
cd openshorts
.\venv\Scripts\Activate.ps1
python -m uvicorn app:app --host 0.0.0.0 --port 8000 --reload

# Terminal 2 - Frontend
cd dashboard
npm run dev
```

Visit: http://localhost:5173

## 🔧 Configuration

Create `.env` file:
```env
GEMINI_API_KEY=your_key_here
UPLOAD_POST_API_KEY=your_key_here
```

## 📝 License

MIT License - Created with ❤️

---
**Made for content creators who want to go viral! 🚀**
"@

$readmeContent | Set-Content -Path ".\README.md" -Encoding UTF8
Write-Host "✓ Created new README.md" -ForegroundColor Green

# 6. Update app title
Write-Host "`n[6/6] Updating app configuration..." -ForegroundColor Cyan

# Update index.html
$indexHtml = Get-Content ".\openshorts\dashboard\index.html" -Raw
$newIndexHtml = $indexHtml -replace "OpenShorts", $NewName
$newIndexHtml | Set-Content ".\openshorts\dashboard\index.html" -Encoding UTF8
Write-Host "✓ Updated index.html" -ForegroundColor Green

Write-Host "`n=== Rebranding Complete! ===" -ForegroundColor Green
Write-Host "New name: $NewName" -ForegroundColor Yellow
Write-Host "`nNext steps:" -ForegroundColor Cyan
Write-Host "1. Delete old .git folder: Remove-Item -Recurse -Force .git" -ForegroundColor White
Write-Host "2. Create new GitHub repo: https://github.com/new" -ForegroundColor White
Write-Host "3. Initialize new git: git init" -ForegroundColor White
Write-Host "4. Add remote: git remote add origin $NewRepo" -ForegroundColor White
Write-Host "5. Push: git add . && git commit -m 'Initial' && git push -u origin main" -ForegroundColor White
