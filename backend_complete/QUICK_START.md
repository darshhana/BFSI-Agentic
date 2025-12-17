# ⚡ QUICK START - 3 Steps to Run MVP

## Step 1: Install (2 min)
```bash
cd backend_complete
python -m venv venv
venv\Scripts\activate  # Windows
# source venv/bin/activate  # Mac/Linux
pip install -r requirements.txt
```

## Step 2: Run (10 sec)
```bash
uvicorn main:app --reload --port 8000
```

## Step 3: Connect Flutter (1 min)
Edit `flutter_app/lib/core/constants/app_constants.dart`:
```dart
static const String baseUrl = 'http://localhost:8000/api/v1';
```

**Done!** ✅

---

## 🧪 Test It

Open: `http://localhost:8000/docs`

Or test:
```bash
curl http://localhost:8000/health
```

---

## ✅ That's It!

**No configuration needed!** Everything works with defaults:
- ✅ SQLite database (auto-created)
- ✅ Mock AI (no setup needed)
- ✅ Local storage (no setup needed)
- ✅ All agents working

**Your MVP is ready!** 🚀

---

## 🔥 Want Firebase? (Optional)

See `EASY_SETUP.md` for Firebase integration (5 min setup).

But you don't need it - everything works without it!

