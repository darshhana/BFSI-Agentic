# 🚀 Quick Setup Guide

## Step 1: Install Dependencies

```bash
cd backend_complete
python -m venv venv

# Windows
venv\Scripts\activate

# Mac/Linux
source venv/bin/activate

pip install -r requirements.txt
```

## Step 2: Run Backend

```bash
uvicorn main:app --reload --port 8000
```

You should see:
```
INFO:     Uvicorn running on http://0.0.0.0:8000
INFO:     Application startup complete.
```

## Step 3: Test Backend

Open browser: `http://localhost:8000/docs`

Or test with curl:
```bash
curl http://localhost:8000/health
```

## Step 4: Connect Flutter App

Edit `flutter_app/lib/core/constants/app_constants.dart`:
```dart
static const String baseUrl = 'http://localhost:8000/api/v1';
```

**For Android Emulator:**
```dart
static const String baseUrl = 'http://10.0.2.2:8000/api/v1';
```

## ✅ Done!

Your backend is now running and ready to connect to the Flutter app!

## 🧪 Test Chat Flow

1. **Initial Message:**
```bash
curl -X POST http://localhost:8000/api/v1/chat/message \
  -H "Content-Type: application/json" \
  -d '{"customer_id": "CUST001", "message": "I need a loan"}'
```

2. **Specify Amount:**
```bash
curl -X POST http://localhost:8000/api/v1/chat/message \
  -H "Content-Type: application/json" \
  -d '{"customer_id": "CUST001", "message": "5 lakhs", "session_id": "SESSION_XXX"}'
```

3. **Approve:**
```bash
curl -X POST http://localhost:8000/api/v1/chat/message \
  -H "Content-Type: application/json" \
  -d '{"customer_id": "CUST001", "message": "yes proceed", "session_id": "SESSION_XXX"}'
```

## 📁 What's Included

✅ **All Agents**: Master, Sales, Verification, Underwriting  
✅ **Database**: SQLite (works out of box)  
✅ **All APIs**: Chat, Applications, File Upload, Sanction Letters  
✅ **Services**: AI, CRM, Credit Bureau, Offer Mart, Storage, PDF  
✅ **Complete Workflow**: From inquiry to approval  

## 🎯 Next Steps

1. Test the backend with Flutter app
2. (Optional) Add Vertex AI for real AI responses
3. (Optional) Switch to PostgreSQL for production
4. (Optional) Deploy to Cloud Run

Everything works with defaults - no configuration needed!

