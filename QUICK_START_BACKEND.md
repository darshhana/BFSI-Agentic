# 🚀 Quick Start: Backend for Flutter App

## 📱 Current Status

**✅ What You Have:**
- Complete Flutter app (working with mock data)
- All UI screens and controllers
- API client ready to connect to backend
- API specifications document

**❌ What You Need:**
- Backend API server
- AI integration (for chat responses)
- Database (to store data)
- File storage (for uploads)

---

## 🎯 MVP Backend - 3 Options

### **Option 1: Quickest (1 Hour) - Use Mock Service**
**Status**: Already working!
- App uses `MockApiService` - no backend needed
- Perfect for demos and testing
- **No action needed** - app works as-is

### **Option 2: Simple Backend (1 Day) - FastAPI Starter**
**What**: Basic API that returns responses
**Steps**:
1. Go to `backend_starter/` folder
2. Run: `pip install -r requirements.txt`
3. Run: `uvicorn main:app --reload --port 8000`
4. Update Flutter: Change `baseUrl` to `http://localhost:8000/api/v1`
5. Done! App now talks to your backend

**What it does:**
- ✅ Receives chat messages
- ✅ Returns responses (simple rule-based)
- ✅ Manages sessions
- ✅ Returns chat history

**What it doesn't do yet:**
- ❌ Real AI (uses simple rules)
- ❌ Database (uses memory)
- ❌ File upload (mock only)

### **Option 3: Full Backend (2-4 Weeks) - Production Ready**
**What**: Complete backend with AI, database, storage
**See**: `MVP_BACKEND_REQUIREMENTS.md` for full details

---

## 🔧 Quick Setup (Option 2)

### Step 1: Install Python Backend
```bash
cd backend_starter
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install -r requirements.txt
```

### Step 2: Run Backend
```bash
uvicorn main:app --reload --port 8000
```

You should see:
```
INFO:     Uvicorn running on http://0.0.0.0:8000
```

### Step 3: Update Flutter App
Edit `flutter_app/lib/core/constants/app_constants.dart`:
```dart
static const String baseUrl = 'http://localhost:8000/api/v1';
```

**For Android Emulator**, use:
```dart
static const String baseUrl = 'http://10.0.2.2:8000/api/v1';
```

### Step 4: Test
1. Run Flutter app
2. Send a message: "I need a loan"
3. Should get response from your backend!

---

## 📊 What Each Endpoint Does

### `POST /api/v1/chat/message`
**Input**: User message
**Output**: AI agent response
**Current**: Simple rule-based responses
**Future**: Real AI (Vertex AI/Gemini)

### `GET /api/v1/chat/status/{session_id}`
**Input**: Session ID
**Output**: Current workflow state and progress
**Current**: Returns mock status
**Future**: Real status from database

### `GET /api/v1/chat/history/{session_id}`
**Input**: Session ID
**Output**: All messages in conversation
**Current**: Returns messages from memory
**Future**: Returns from database

---

## 🎯 Next Steps (Priority Order)

### **Week 1: Make It Work**
1. ✅ Run backend starter (you're here!)
2. ✅ Connect Flutter app
3. ✅ Test chat flow

### **Week 2: Add AI**
1. Set up Google Cloud Project
2. Enable Vertex AI API
3. Replace mock responses with Vertex AI
4. Test AI responses

### **Week 3: Add Database**
1. Set up Cloud SQL (PostgreSQL)
2. Create database schema
3. Replace in-memory storage
4. Test persistence

### **Week 4: Add Features**
1. File upload (Cloud Storage)
2. PDF generation (Sanction letters)
3. Deploy to Cloud Run
4. Production testing

---

## 🔍 Testing Your Backend

### Test with curl:
```bash
# Health check
curl http://localhost:8000/health

# Send message
curl -X POST http://localhost:8000/api/v1/chat/message \
  -H "Content-Type: application/json" \
  -d '{
    "customer_id": "CUST001",
    "message": "I need a loan"
  }'
```

### Test with Browser:
Visit: `http://localhost:8000/docs`
- Interactive API documentation
- Test endpoints directly

---

## 🐛 Troubleshooting

### Backend won't start
- Check Python version: `python --version` (need 3.8+)
- Check if port 8000 is free
- Try different port: `--port 8001`

### Flutter can't connect
- **Android Emulator**: Use `10.0.2.2` instead of `localhost`
- **Physical Device**: Use your computer's IP address
- Check firewall settings
- Make sure backend is running

### CORS errors
- Backend already has CORS enabled
- If issues, check `allow_origins` in `main.py`

---

## 📚 Documentation

- **Full Requirements**: See `MVP_BACKEND_REQUIREMENTS.md`
- **API Specs**: See `API_SPECIFICATIONS.md`
- **Backend Code**: See `backend_starter/main.py`

---

## ✅ Summary

**Right Now:**
- App works with mock data ✅
- No backend needed for testing ✅

**To Add Backend:**
1. Run `backend_starter/main.py` (5 minutes)
2. Update Flutter `baseUrl` (1 minute)
3. Test! (2 minutes)

**Total Time: ~10 minutes to have working backend!**

Then gradually add:
- Real AI (Vertex AI)
- Database (PostgreSQL)
- File storage (Cloud Storage)
- Deploy (Cloud Run)

---

## 🎉 You're Ready!

Start with the backend starter, test it works, then gradually add features. The Flutter app is already built and ready - you just need to connect it to a real backend!

