# Tata Capital Personal Loan Assistant - Complete Backend

Complete backend implementation with all agents, services, and database integration.

## 🚀 Quick Start

### 1. Install Dependencies
```bash
cd backend_complete
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install -r requirements.txt
```

### 2. Configure Environment (Optional)
```bash
cp .env.example .env
# Edit .env with your settings (optional for local development)
```

### 3. Run Backend
```bash
uvicorn main:app --reload --port 8000
```

Backend will be available at: `http://localhost:8000`

### 4. Test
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

## 📁 Project Structure

```
backend_complete/
├── agents/              # AI Agents
│   ├── master_agent.py         # Orchestrates all agents
│   ├── sales_agent.py          # Handles loan inquiries
│   ├── verification_agent.py   # KYC verification
│   └── underwriting_agent.py   # Loan approval decisions
├── database/           # Database layer
│   ├── models.py               # SQLAlchemy models
│   └── database.py             # Database operations
├── services/           # External services
│   ├── ai_service.py           # Vertex AI integration
│   ├── crm_service.py          # Customer data (mock)
│   ├── credit_bureau_service.py # Credit scores (mock)
│   ├── offer_mart_service.py   # Loan offers (mock)
│   ├── storage_service.py      # File storage
│   └── pdf_service.py          # PDF generation
├── main.py             # FastAPI application
├── requirements.txt     # Python dependencies
├── .env.example        # Environment variables template
└── README.md           # This file
```

## 🎯 Features

### ✅ Implemented

1. **Complete Agent System**
   - Master Agent (orchestrator)
   - Sales Agent (loan inquiries & negotiations)
   - Verification Agent (KYC verification)
   - Underwriting Agent (approval decisions)

2. **Database Integration**
   - SQLite (default, no setup needed)
   - PostgreSQL support (via DATABASE_URL)
   - All models and operations

3. **API Endpoints**
   - `POST /api/v1/chat/message` - Chat with agents
   - `GET /api/v1/chat/status/{session_id}` - Get workflow status
   - `GET /api/v1/chat/history/{session_id}` - Get chat history
   - `GET /api/v1/applications/{application_id}` - Get application status
   - `POST /api/v1/upload/salary-slip` - Upload files
   - `GET /api/v1/sanction-letter/{application_id}` - Get sanction letter

4. **Services**
   - AI Service (Vertex AI ready, falls back to mock)
   - CRM Service (mock customer data)
   - Credit Bureau Service (mock credit scores)
   - Offer Mart Service (mock loan offers)
   - Storage Service (local or Cloud Storage)
   - PDF Service (sanction letter generation)

## 🔧 Configuration

### Database

**SQLite (Default - No Setup)**
- Works out of the box
- Database file: `tata_capital.db` in project root

**PostgreSQL (Production)**
```bash
# Set in .env
DATABASE_URL=postgresql://user:password@localhost:5432/tata_capital
```

### AI Integration (Optional)

**Vertex AI**
```bash
# Set in .env
VERTEX_AI_PROJECT_ID=your-project-id
VERTEX_AI_LOCATION=us-central1

# Install Vertex AI
pip install google-cloud-aiplatform
```

**Without Vertex AI**
- Uses mock responses (works fine for testing)
- All agents still function

### File Storage

**Local Storage (Default)**
- Files saved to `storage/` folder
- No configuration needed

**Cloud Storage (Production)**
```bash
# Set in .env
USE_CLOUD_STORAGE=true
GCS_BUCKET_NAME=your-bucket-name

# Install Cloud Storage
pip install google-cloud-storage
```

## 📊 API Documentation

Once running, visit:
- **Swagger UI**: `http://localhost:8000/docs`
- **ReDoc**: `http://localhost:8000/redoc`

## 🔄 Workflow

1. **Initial** → Customer asks about loan
2. **Sales Negotiation** → Sales agent provides terms
3. **Verification** → Verification agent checks KYC
4. **Underwriting** → Underwriting agent approves/rejects
5. **Approved** → Sanction letter generated

## 🧪 Testing

### Test Chat Flow
```bash
# 1. Initial inquiry
curl -X POST http://localhost:8000/api/v1/chat/message \
  -H "Content-Type: application/json" \
  -d '{"customer_id": "CUST001", "message": "I need a loan"}'

# 2. Specify amount
curl -X POST http://localhost:8000/api/v1/chat/message \
  -H "Content-Type: application/json" \
  -d '{"customer_id": "CUST001", "message": "5 lakhs", "session_id": "SESSION_XXX"}'

# 3. Approve
curl -X POST http://localhost:8000/api/v1/chat/message \
  -H "Content-Type: application/json" \
  -d '{"customer_id": "CUST001", "message": "yes, proceed", "session_id": "SESSION_XXX"}'
```

## 🚢 Deployment

### Local Development
```bash
uvicorn main:app --reload --port 8000
```

### Production (Cloud Run)
```bash
# Build and deploy
gcloud run deploy tata-capital-api \
  --source . \
  --platform managed \
  --region us-central1 \
  --allow-unauthenticated \
  --set-env-vars DATABASE_URL=postgresql://...
```

## 📝 Notes

- **Mock Services**: CRM, Credit Bureau, and Offer Mart are mocked for MVP
- **AI Service**: Falls back to mock if Vertex AI not configured
- **Database**: SQLite by default, easy to switch to PostgreSQL
- **Storage**: Local by default, Cloud Storage optional
- **PDF**: Simple text-based by default, reportlab optional for better PDFs

## 🔗 Connect Flutter App

Update Flutter app:
```dart
// lib/core/constants/app_constants.dart
static const String baseUrl = 'http://localhost:8000/api/v1';
// For Android emulator: 'http://10.0.2.2:8000/api/v1'
```

## ✅ What's Complete

- ✅ All agents implemented
- ✅ Database models and operations
- ✅ All API endpoints
- ✅ File upload
- ✅ PDF generation
- ✅ Workflow tracking
- ✅ Error handling
- ✅ CORS configured

## 🎉 Ready to Use!

The backend is complete and ready to connect to your Flutter app!

