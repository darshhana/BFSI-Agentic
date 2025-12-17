# 🪟 Windows Setup Guide

## Quick Start for Windows

### Option 1: Double-Click Script (Easiest!)

1. **Double-click** `run_backend.bat`
2. Wait for it to install and start
3. Done! Backend running at `http://localhost:8000`

### Option 2: PowerShell Script

1. Right-click `run_backend.ps1`
2. Select "Run with PowerShell"
3. If you get execution policy error, run this first:
   ```powershell
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   ```
4. Then run the script again

### Option 3: Manual Steps

```powershell
# 1. Navigate to backend folder
cd backend_complete

# 2. Create virtual environment
py -m venv venv

# 3. Activate it
.\venv\Scripts\Activate.ps1

# 4. Install dependencies
pip install -r requirements.txt

# 5. Run server
uvicorn main:app --reload --port 8000
```

---

## ⚠️ Important Notes for Windows

### Use `py` instead of `python`

On Windows, use:
- ✅ `py -m venv venv` (correct)
- ❌ `python -m venv venv` (might not work)

### PowerShell Execution Policy

If you get an error about execution policy:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Activate Script

Use:
- ✅ `.\venv\Scripts\Activate.ps1` (PowerShell)
- ✅ `venv\Scripts\activate.bat` (Command Prompt)

---

## 🧪 Test It Works

After starting, open browser:
- **API Docs**: http://localhost:8000/docs
- **Health Check**: http://localhost:8000/health

Or test with PowerShell:
```powershell
Invoke-WebRequest http://localhost:8000/health
```

---

## ✅ That's It!

The backend is now running. Connect your Flutter app and test!

