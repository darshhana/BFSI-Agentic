# 🔧 Configure Real Services

## Overview

The backend now supports **both mock and real services**. By default, it uses **mock data** for easy testing. You can switch to real services by configuring environment variables.

---

## ✅ Current Status: Using Mock Data

All services are currently using **mock data** (as designed for MVP).

---

## 🔄 How to Switch to Real Services

### Step 1: Create `.env` File

Create a `.env` file in the `backend_complete` folder:

```bash
cd backend_complete
copy .env.example .env
```

### Step 2: Configure Services

Edit `.env` file and set the services you want to use:

```env
# Enable real services (set to 'true')
USE_REAL_AI=true
USE_REAL_CRM=true
USE_REAL_CREDIT_BUREAU=true
USE_REAL_OFFER_MART=true

# Add your API credentials
CRM_API_URL=https://your-crm-api.com/api
CRM_API_KEY=your-api-key

CREDIT_BUREAU_API_URL=https://your-credit-bureau-api.com/api
CREDIT_BUREAU_API_KEY=your-api-key

OFFER_MART_API_URL=https://your-offer-mart-api.com/api
OFFER_MART_API_KEY=your-api-key
```

### Step 3: Restart Backend

```powershell
# Stop current backend (Ctrl+C)
# Restart
uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

---

## 📋 Service Configuration Details

### 1. AI Service (Vertex AI/Gemini)

**Enable:**
```env
USE_REAL_AI=true
GOOGLE_CLOUD_PROJECT=your-project-id
GOOGLE_APPLICATION_CREDENTIALS=path/to/service-account-key.json
VERTEX_AI_LOCATION=us-central1
VERTEX_AI_MODEL=gemini-pro
```

**Install:**
```bash
pip install google-cloud-aiplatform
```

---

### 2. CRM Service

**Enable:**
```env
USE_REAL_CRM=true
CRM_API_URL=https://your-crm-api.com/api
CRM_API_KEY=your-crm-api-key
```

**Expected API Endpoints:**
- `GET /customers/{customer_id}` - Get customer details
- `POST /kyc/verify` - Verify KYC (body: `{"customer_id": "..."}`)

**Response Format:**
```json
{
  "success": true,
  "customer": {
    "customer_id": "...",
    "name": "...",
    "kyc_status": "verified"
  }
}
```

---

### 3. Credit Bureau Service

**Enable:**
```env
USE_REAL_CREDIT_BUREAU=true
CREDIT_BUREAU_API_URL=https://your-credit-bureau-api.com/api
CREDIT_BUREAU_API_KEY=your-api-key
CREDIT_BUREAU_PROVIDER=cibil  # or experian, equifax
```

**Expected API Endpoints:**
- `GET /credit-score/{customer_id}?provider=cibil` - Get credit score
- `GET /credit-history/{customer_id}?provider=cibil` - Get credit history

**Response Format:**
```json
{
  "credit_score": 780,
  "pre_approved_limit": 600000,
  "score_category": "excellent",
  "payment_history": "excellent",
  "last_updated": "2024-03-15T00:00:00Z"
}
```

---

### 4. Offer Mart Service

**Enable:**
```env
USE_REAL_OFFER_MART=true
OFFER_MART_API_URL=https://your-offer-mart-api.com/api
OFFER_MART_API_KEY=your-api-key
```

**Expected API Endpoints:**
- `GET /offers/{customer_id}` - Get pre-approved offers

**Response Format:**
```json
{
  "pre_approved_limit": 600000,
  "interest_rate_range": {
    "min": 11.5,
    "max": 13.5,
    "recommended": 12.5
  },
  "tenure_options": [12, 24, 36, 48, 60]
}
```

---

## 🔄 Fallback Behavior

**If real API fails:**
- Automatically falls back to mock data
- Error is logged but doesn't crash the app
- User experience continues smoothly

**This ensures:**
- ✅ App always works (even if APIs are down)
- ✅ Easy testing (can disable real APIs anytime)
- ✅ Graceful degradation

---

## 🧪 Testing

### Test with Mock (Current):
```env
# .env file
USE_REAL_CRM=false
USE_REAL_CREDIT_BUREAU=false
USE_REAL_OFFER_MART=false
```

### Test with Real APIs:
```env
# .env file
USE_REAL_CRM=true
CRM_API_URL=https://your-api.com
CRM_API_KEY=your-key
```

---

## 📝 Example .env File

```env
# AI Service
USE_REAL_AI=false
# GOOGLE_CLOUD_PROJECT=your-project
# GOOGLE_APPLICATION_CREDENTIALS=path/to/key.json

# CRM Service
USE_REAL_CRM=false
# CRM_API_URL=https://your-crm-api.com/api
# CRM_API_KEY=your-api-key

# Credit Bureau
USE_REAL_CREDIT_BUREAU=false
# CREDIT_BUREAU_API_URL=https://your-credit-bureau.com/api
# CREDIT_BUREAU_API_KEY=your-api-key
# CREDIT_BUREAU_PROVIDER=cibil

# Offer Mart
USE_REAL_OFFER_MART=false
# OFFER_MART_API_URL=https://your-offer-mart.com/api
# OFFER_MART_API_KEY=your-api-key

# Database (SQLite by default)
DATABASE_URL=sqlite:///./tata_capital.db
```

---

## ✅ Summary

- **Default**: Mock data (works out of the box)
- **Real Services**: Configure via `.env` file
- **Fallback**: Automatic fallback to mock if real API fails
- **Easy Switch**: Just change environment variables

**Your app is ready for both mock and real services!** 🎉

