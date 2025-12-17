# 🔍 Get Your Computer's IP Address

## For Physical Device (Same WiFi)

If you're using a **physical Android device** on the same WiFi, you need your **computer's IP address**, NOT `10.0.2.2`.

### Step 1: Get Your IP

**Windows PowerShell:**
```powershell
ipconfig | findstr /i "IPv4"
```

**Or:**
```powershell
ipconfig
```
Look for "IPv4 Address" under your WiFi adapter (usually starts with `192.168.x.x` or `10.x.x.x`)

### Step 2: Update Flutter App

Edit `flutter_app/lib/core/constants/app_constants.dart`:

```dart
// Replace with YOUR computer's IP
static const String baseUrl = 'http://192.168.1.XXX:8000/api/v1';
```

**Example:**
```dart
static const String baseUrl = 'http://192.168.1.100:8000/api/v1';
```

### Step 3: Hot Restart Flutter

Press `R` (capital R) in Flutter terminal to hot restart.

---

## For Android Emulator

If using **Android Emulator**, use:
```dart
static const String baseUrl = 'http://10.0.2.2:8000/api/v1';
```

---

## Test Connection

### From Your Phone Browser:
Open: `http://YOUR_IP:8000/health`

Should show: `{"status": "healthy", ...}`

### From Flutter:
Check the debug console for:
- `📤 Sending message to: ...`
- `✅ Response received: ...`
- Or `❌ Error: ...`

---

## Backend Must Be Running

Make sure backend is running with:
```powershell
uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

You should see:
```
INFO: Uvicorn running on http://0.0.0.0:8000
```

