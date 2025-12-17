# 🚀 EASY SETUP - Run MVP in 5 Minutes

## ✅ What Works WITHOUT Any Configuration

**Good News!** The backend works **completely** with **ZERO configuration** needed:

- ✅ SQLite database (auto-created)
- ✅ Mock AI responses (no Vertex AI needed)
- ✅ Mock services (CRM, Credit Bureau, Offer Mart)
- ✅ Local file storage
- ✅ All agents working

**You can run it RIGHT NOW without setting up anything!**

---

## 📋 Step-by-Step Setup (5 Minutes)

### Step 1: Install Python Dependencies (2 minutes)

```bash
cd backend_complete

# Create virtual environment
python -m venv venv

# Activate it
# Windows:
venv\Scripts\activate
# Mac/Linux:
source venv/bin/activate

# Install packages
pip install -r requirements.txt
```

### Step 2: Run Backend (30 seconds)

```bash
uvicorn main:app --reload --port 8000
```

**That's it!** Backend is running at `http://localhost:8000`

### Step 3: Test It (30 seconds)

Open browser: `http://localhost:8000/docs`

Or test with curl:
```bash
curl http://localhost:8000/health
```

### Step 4: Connect Flutter App (1 minute)

Edit `flutter_app/lib/core/constants/app_constants.dart`:
```dart
static const String baseUrl = 'http://localhost:8000/api/v1';
```

**For Android Emulator:**
```dart
static const String baseUrl = 'http://10.0.2.2:8000/api/v1';
```

**For Physical Device:**
```dart
// Use your computer's IP address
static const String baseUrl = 'http://192.168.1.XXX:8000/api/v1';
```

---

## 🔥 Optional: Firebase Integration (If You Want)

Firebase is **OPTIONAL**. The backend works fine without it.

### Why Use Firebase?

- **Real-time sync** between Flutter app and backend
- **Cloud storage** for files (instead of local)
- **Better for production**

### Firebase Setup (5 minutes)

#### 1. Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add project"
3. Name: `tata-capital-loans` (or any name)
4. Disable Google Analytics (optional)
5. Click "Create project"

#### 2. Enable Firestore

1. Go to "Firestore Database"
2. Click "Create database"
3. Start in **test mode**
4. Choose location (closest to you)
5. Click "Enable"

#### 3. Enable Storage

1. Go to "Storage"
2. Click "Get started"
3. Start in **test mode**
4. Click "Done"

#### 4. Get Firebase Credentials

1. Go to Project Settings (gear icon)
2. Scroll to "Your apps"
3. Click "Add app" → Web (</> icon)
4. Register app (name: "Backend")
5. Copy the config (you'll see something like):

```javascript
const firebaseConfig = {
  apiKey: "AIza...",
  authDomain: "your-project.firebaseapp.com",
  projectId: "your-project-id",
  storageBucket: "your-project.appspot.com",
  messagingSenderId: "123456789",
  appId: "1:123456789:web:abc123"
};
```

#### 5. Add Firebase to Backend

Create `backend_complete/.env` file:
```bash
# Firebase Configuration (Optional)
FIREBASE_PROJECT_ID=your-project-id
FIREBASE_STORAGE_BUCKET=your-project.appspot.com
USE_FIREBASE_STORAGE=true
```

#### 6. Install Firebase Admin SDK

```bash
pip install firebase-admin
```

#### 7. Download Service Account Key

1. Go to Project Settings → Service Accounts
2. Click "Generate new private key"
3. Download JSON file
4. Save as `backend_complete/firebase-service-account.json`
5. Add to `.gitignore` (already added)

---

## 🎯 Configuration Summary

### **Minimum (Works Now):**
- ✅ Nothing! Just run `uvicorn main:app --reload`

### **Optional Enhancements:**

| Feature | Required? | Setup Time |
|---------|-----------|------------|
| Firebase Storage | No | 5 min |
| Vertex AI | No | 10 min |
| PostgreSQL | No | 15 min |

---

## 📝 Environment Variables (Optional)

Create `backend_complete/.env` file (optional):

```bash
# Database (Optional - defaults to SQLite)
# DATABASE_URL=sqlite:///./tata_capital.db
# DATABASE_URL=postgresql://user:pass@localhost:5432/tata_capital

# Vertex AI (Optional - uses mock if not set)
# VERTEX_AI_PROJECT_ID=your-project-id
# VERTEX_AI_LOCATION=us-central1

# Firebase (Optional - uses local storage if not set)
# FIREBASE_PROJECT_ID=your-project-id
# FIREBASE_STORAGE_BUCKET=your-project.appspot.com
# USE_FIREBASE_STORAGE=true

# Server (Optional - defaults shown)
# PORT=8000
# HOST=0.0.0.0
```

**You don't need to create this file!** Everything works with defaults.

---

## 🧪 Test Everything Works

### 1. Test Backend Health
```bash
curl http://localhost:8000/health
```

Should return:
```json
{
  "status": "healthy",
  "services": {
    "database": "connected",
    "ai_service": "unavailable",
    "storage": "available"
  }
}
```

### 2. Test Chat
```bash
curl -X POST http://localhost:8000/api/v1/chat/message \
  -H "Content-Type: application/json" \
  -d '{"customer_id": "CUST001", "message": "I need a loan"}'
```

Should return a response from the sales agent!

### 3. Test Flutter App

1. Run Flutter app
2. Send a message: "I need a loan"
3. Should get response from backend!

---

## ✅ Checklist

- [ ] Python installed (3.8+)
- [ ] Dependencies installed (`pip install -r requirements.txt`)
- [ ] Backend running (`uvicorn main:app --reload`)
- [ ] Flutter app connected (updated `baseUrl`)
- [ ] Test chat works

**That's all you need!**

---

## 🚨 Troubleshooting

### Backend won't start
- Check Python version: `python --version` (need 3.8+)
- Check port 8000 is free
- Try: `uvicorn main:app --reload --port 8001`

### Flutter can't connect
- **Android Emulator**: Use `10.0.2.2` instead of `localhost`
- **Physical Device**: Use your computer's IP address
- Check firewall settings
- Make sure backend is running

### Database errors
- Delete `tata_capital.db` file and restart
- Database will be recreated automatically

---

## 🎉 You're Done!

**The backend is running and ready!**

- ✅ All agents working
- ✅ Database storing data
- ✅ API endpoints ready
- ✅ Flutter app can connect

**No additional configuration needed!**

---

## 📚 Next Steps (Optional)

1. **Add Vertex AI** - For real AI responses (see `README.md`)
2. **Add Firebase** - For cloud storage (see above)
3. **Deploy to Cloud Run** - For production (see `README.md`)

But for MVP testing, **you're all set!** 🚀

