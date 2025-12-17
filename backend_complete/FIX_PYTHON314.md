# 🔧 Fix for Python 3.14 Compatibility Issue

## Problem
SQLAlchemy 2.0.23 doesn't fully support Python 3.14. You're getting:
```
AssertionError: Class <class 'sqlalchemy.sql.elements.SQLCoreOperations'> directly inherits TypingOnly but has additional attributes
```

## Solution: Upgrade SQLAlchemy

Run this command in your activated virtual environment:

```powershell
pip install --upgrade "sqlalchemy>=2.0.36"
```

Or reinstall all requirements:
```powershell
pip install -r requirements.txt --upgrade
```

## Alternative: Use Python 3.11 or 3.12 (Recommended)

If upgrading doesn't work, use Python 3.11 or 3.12 instead:

### Option 1: Install Python 3.12
1. Download from [python.org](https://www.python.org/downloads/)
2. Install Python 3.12
3. Create new venv: `py -3.12 -m venv venv`

### Option 2: Use Python 3.11
```powershell
py -3.11 -m venv venv
.\venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

## Quick Fix Command

```powershell
# Make sure venv is activated
.\venv\Scripts\Activate.ps1

# Upgrade SQLAlchemy
pip install --upgrade "sqlalchemy>=2.0.36"

# Try running again
uvicorn main:app --reload --port 8000
```

