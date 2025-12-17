# Tata Capital Loan Assistant - Backend Starter

Quick start backend template for the Flutter app.

## 🚀 Quick Start

### 1. Install Dependencies
```bash
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install -r requirements.txt
```

### 2. Run Locally
```bash
uvicorn main:app --reload --port 8000
```

API will be available at: `http://localhost:8000`

### 3. Test Endpoints
```bash
# Health check
curl http://localhost:8000/health

# Send chat message
curl -X POST http://localhost:8000/api/v1/chat/message \
  -H "Content-Type: application/json" \
  -d '{
    "customer_id": "CUST001",
    "message": "I need a loan"
  }'
```

### 4. Update Flutter App
In `flutter_app/lib/core/constants/app_constants.dart`:
```dart
static const String baseUrl = 'http://localhost:8000/api/v1';
```

## 📋 Next Steps

1. **Add Database**: Replace in-memory storage with PostgreSQL
2. **Add Vertex AI**: Replace `generate_mock_response()` with real AI
3. **Add Agent Logic**: Implement Master/Sales/Verification/Underwriting agents
4. **Add File Upload**: Implement Cloud Storage integration
5. **Add PDF Generation**: Generate sanction letters
6. **Deploy to Cloud Run**: Production deployment

## 🔧 Development

### Project Structure
```
backend_starter/
├── main.py              # Main API file
├── requirements.txt     # Python dependencies
├── README.md           # This file
└── .env                # Environment variables (create this)
```

### Environment Variables
Create `.env` file:
```
DATABASE_URL=postgresql://user:pass@localhost/dbname
VERTEX_AI_PROJECT_ID=your-project-id
GCS_BUCKET_NAME=your-bucket-name
```

## 📚 API Documentation

Once running, visit:
- Swagger UI: `http://localhost:8000/docs`
- ReDoc: `http://localhost:8000/redoc`

## 🚢 Deploy to Cloud Run

```bash
# Build and deploy
gcloud run deploy tata-capital-api \
  --source . \
  --platform managed \
  --region us-central1 \
  --allow-unauthenticated
```

## 📝 Notes

- Currently uses in-memory storage (data lost on restart)
- Mock AI responses (replace with Vertex AI)
- CORS allows all origins (restrict in production)
- No authentication (add JWT/Firebase Auth)

