# MVP Backend Requirements
## Tata Capital Personal Loan Assistant - Backend Implementation Guide

---

## 📱 **What's Already Done in Flutter App**

### ✅ **Frontend Features (Complete)**
1. **Chat Interface**
   - Real-time chat UI with message bubbles
   - User input handling
   - Loading states and error handling
   - Session management

2. **Screens**
   - Splash screen
   - Chat screen (main interface)
   - Loan details screen
   - Status screen
   - File upload screen
   - PDF viewer screen

3. **Controllers**
   - `ChatController` - Handles chat logic
   - `LoanController` - Manages loan applications
   - `FileUploadController` - Handles file uploads

4. **Services**
   - `ApiService` - HTTP client ready for backend
   - `MockApiService` - Currently active (simulates backend)
   - `FirebaseService` - For session/chat storage (optional)

5. **Models**
   - `ChatMessage` - Message data structure
   - `LoanApplication` - Application data structure
   - `Customer` - Customer data structure

### 🔄 **Current State**
- App uses **MockApiService** (works without backend)
- All API calls are mocked with simple responses
- Firebase is configured but optional
- App is fully functional for demo/testing

---

## 🎯 **MVP Backend - What You Need to Build**

### **Priority 1: Core Chat API (Essential)**

#### **1.1 POST /api/v1/chat/message**
**Purpose**: Main chat endpoint - processes user messages and returns AI agent responses

**What it needs to do:**
1. Receive user message + customer_id + session_id
2. Use AI (Vertex AI/Gemini) to understand intent
3. Route to appropriate agent (sales/verification/underwriting)
4. Generate natural language response
5. Update workflow state
6. Return response with agent status

**Tech Stack Options:**
- **Python FastAPI** (Recommended for MVP)
- **Node.js Express** (Alternative)
- **Google Vertex AI** (for AI responses)
- **Cloud SQL/PostgreSQL** (for data storage)

**Implementation Steps:**
```python
# Example FastAPI structure
@app.post("/api/v1/chat/message")
async def send_message(request: ChatRequest):
    # 1. Load conversation history
    # 2. Call Vertex AI to understand intent
    # 3. Determine which agent should respond
    # 4. Call agent-specific logic
    # 5. Generate response
    # 6. Save to database
    # 7. Return response
```

#### **1.2 GET /api/v1/chat/status/{session_id}**
**Purpose**: Get current workflow status and progress

**What it needs to do:**
- Return current state (sales_negotiation, verification, underwriting, etc.)
- Return active agent
- Return progress percentage
- Return workflow steps with status

#### **1.3 GET /api/v1/chat/history/{session_id}**
**Purpose**: Get conversation history

**What it needs to do:**
- Return all messages for a session
- Support pagination (limit/offset)
- Return in chronological order

---

### **Priority 2: Agent System (Core Logic)**

#### **2.1 Master Agent (Orchestrator)**
- Routes messages to appropriate sub-agents
- Maintains workflow state
- Tracks conversation context

#### **2.2 Sales Agent**
- Handles loan inquiries
- Provides loan terms (amount, interest, EMI)
- Negotiates loan parameters
- Triggers application creation

#### **2.3 Verification Agent**
- Verifies customer KYC
- Validates customer data
- Checks eligibility

#### **2.4 Underwriting Agent**
- Evaluates credit score
- Makes approval/rejection decision
- Generates loan terms

**Implementation Approach:**
```python
class MasterAgent:
    def process_message(self, message, session):
        intent = self.detect_intent(message)
        
        if intent == "loan_request":
            return SalesAgent().handle(message, session)
        elif intent == "approve":
            return VerificationAgent().handle(message, session)
        elif intent == "verify":
            return UnderwritingAgent().handle(message, session)
```

---

### **Priority 3: External Service Integrations (Mock for MVP)**

#### **3.1 CRM Server (Mock)**
- Customer data lookup
- KYC verification
- **MVP**: Return hardcoded customer data

#### **3.2 Credit Bureau (Mock)**
- Credit score lookup
- Credit history
- **MVP**: Return mock credit score (780)

#### **3.3 Offer Mart (Mock)**
- Pre-approved offers
- EMI calculation
- **MVP**: Return hardcoded offers

**Note**: For MVP, these can be simple mock functions. Real integrations come later.

---

### **Priority 4: Loan Application APIs**

#### **4.1 POST /api/v1/applications/create**
**Purpose**: Create loan application after customer approval

**What it needs to do:**
- Create application record
- Link to session
- Set initial status (pending)
- Return application_id

#### **4.2 GET /api/v1/applications/{application_id}**
**Purpose**: Get application status and details

**What it needs to do:**
- Return application details
- Return workflow steps
- Return approval status
- Return sanction letter URL if approved

---

### **Priority 5: File Upload**

#### **5.1 POST /api/v1/upload/salary-slip**
**Purpose**: Upload salary slip for verification

**What it needs to do:**
- Accept multipart/form-data
- Upload to Cloud Storage (GCS)
- Extract salary data (OCR - optional for MVP)
- Return file URL and extracted data

**Tech Stack:**
- **Cloud Storage** (GCS) for file storage
- **Document AI** (optional - for OCR)

---

### **Priority 6: Sanction Letter**

#### **6.1 GET /api/v1/sanction-letter/{application_id}**
**Purpose**: Get sanction letter PDF URL

**What it needs to do:**
- Generate PDF (if not exists)
- Upload to Cloud Storage
- Return public URL

**Tech Stack:**
- **PDF Generation Library** (reportlab, weasyprint)
- **Cloud Storage** for hosting

---

## 🏗️ **Recommended Tech Stack for MVP**

### **Backend Framework**
- **Python FastAPI** (Fast, modern, easy to deploy)
- **Alternative**: Node.js Express

### **AI/ML**
- **Google Vertex AI (Gemini)** - For chat responses
- **Alternative**: OpenAI GPT-4

### **Database**
- **Cloud SQL (PostgreSQL)** - For production
- **SQLite** - For local development
- **Firestore** - Alternative (NoSQL)

### **Storage**
- **Cloud Storage (GCS)** - For files (salary slips, PDFs)

### **Deployment**
- **Cloud Run** - Serverless, auto-scaling
- **Alternative**: App Engine, Compute Engine

### **Authentication** (Optional for MVP)
- **Firebase Auth** - Simple to integrate
- **JWT Tokens** - Custom auth

---

## 📋 **MVP Implementation Checklist**

### **Phase 1: Basic Chat (Week 1)**
- [ ] Set up FastAPI project
- [ ] Create database schema (sessions, messages, applications)
- [ ] Implement POST /chat/message (with mock AI)
- [ ] Implement GET /chat/status
- [ ] Implement GET /chat/history
- [ ] Deploy to Cloud Run
- [ ] Update Flutter app to use real API

### **Phase 2: AI Integration (Week 2)**
- [ ] Set up Vertex AI/Gemini
- [ ] Implement intent detection
- [ ] Implement Master Agent routing
- [ ] Implement Sales Agent
- [ ] Test end-to-end chat flow

### **Phase 3: Workflow Agents (Week 3)**
- [ ] Implement Verification Agent
- [ ] Implement Underwriting Agent
- [ ] Implement application creation
- [ ] Implement status tracking

### **Phase 4: File & Documents (Week 4)**
- [ ] Implement file upload endpoint
- [ ] Set up Cloud Storage
- [ ] Implement PDF generation
- [ ] Implement sanction letter endpoint

### **Phase 5: Polish & Deploy (Week 5)**
- [ ] Error handling
- [ ] Logging & monitoring
- [ ] Rate limiting
- [ ] Security hardening
- [ ] Production deployment

---

## 🔧 **Quick Start: Minimal Backend (1 Day MVP)**

### **Step 1: Create FastAPI Project**
```bash
mkdir backend
cd backend
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install fastapi uvicorn python-dotenv
```

### **Step 2: Create main.py**
```python
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel

app = FastAPI()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # Change in production
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

class ChatRequest(BaseModel):
    customer_id: str
    message: str
    session_id: str = None

@app.post("/api/v1/chat/message")
async def send_message(request: ChatRequest):
    # Simple mock response
    return {
        "success": True,
        "session_id": request.session_id or "SESSION123",
        "response": "I understand you need a loan. What amount are you looking for?",
        "agent_status": {
            "current_agent": "sales_agent",
            "state": "sales_negotiation",
            "workflow_step": "sales_negotiation"
        },
        "metadata": {
            "timestamp": "2024-03-20T10:00:00Z",
            "response_time_ms": 200
        }
    }

@app.get("/api/v1/chat/status/{session_id}")
async def get_status(session_id: str):
    return {
        "success": True,
        "session_id": session_id,
        "current_state": "sales_negotiation",
        "active_agent": "sales_agent",
        "progress": 25
    }

@app.get("/api/v1/chat/history/{session_id}")
async def get_history(session_id: str):
    return {
        "success": True,
        "session_id": session_id,
        "messages": []
    }
```

### **Step 3: Run Locally**
```bash
uvicorn main:app --reload --port 8000
```

### **Step 4: Update Flutter App**
```dart
// lib/core/constants/app_constants.dart
static const String baseUrl = 'http://localhost:8000/api/v1';
```

### **Step 5: Test**
- Run Flutter app
- Send a message
- Should get response from your backend!

---

## 🚀 **Next Steps After MVP**

1. **Add Database**: Store sessions, messages, applications
2. **Add Vertex AI**: Real AI responses instead of mock
3. **Add Agent Logic**: Implement routing and workflow
4. **Add File Upload**: Cloud Storage integration
5. **Add PDF Generation**: Sanction letter creation
6. **Deploy to Cloud Run**: Production deployment
7. **Add Monitoring**: Logging, error tracking
8. **Add Authentication**: Secure API access

---

## 📊 **Database Schema (PostgreSQL)**

```sql
-- Sessions
CREATE TABLE sessions (
    session_id VARCHAR(255) PRIMARY KEY,
    customer_id VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'active',
    current_state VARCHAR(100),
    active_agent VARCHAR(100),
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- Messages
CREATE TABLE messages (
    id VARCHAR(255) PRIMARY KEY,
    session_id VARCHAR(255) REFERENCES sessions(session_id),
    sender VARCHAR(50) NOT NULL, -- 'customer' or 'agent'
    message TEXT NOT NULL,
    agent_type VARCHAR(100),
    metadata JSONB,
    timestamp TIMESTAMP DEFAULT NOW()
);

-- Applications
CREATE TABLE applications (
    application_id VARCHAR(255) PRIMARY KEY,
    customer_id VARCHAR(255) NOT NULL,
    session_id VARCHAR(255) REFERENCES sessions(session_id),
    requested_amount DECIMAL(12,2),
    approved_amount DECIMAL(12,2),
    tenure_months INTEGER,
    interest_rate DECIMAL(5,2),
    emi DECIMAL(10,2),
    status VARCHAR(50),
    approval_type VARCHAR(50),
    sanction_letter_url TEXT,
    created_at TIMESTAMP DEFAULT NOW(),
    approved_at TIMESTAMP
);

-- Workflow Steps
CREATE TABLE workflow_steps (
    id SERIAL PRIMARY KEY,
    application_id VARCHAR(255) REFERENCES applications(application_id),
    step VARCHAR(100) NOT NULL,
    status VARCHAR(50) NOT NULL,
    timestamp TIMESTAMP DEFAULT NOW()
);
```

---

## 🎯 **MVP Success Criteria**

✅ **Must Have:**
- Chat API working (send/receive messages)
- Basic AI responses (can be simple rule-based)
- Session management
- Application creation
- Status tracking

✅ **Nice to Have:**
- Real Vertex AI integration
- File upload
- PDF generation
- Full workflow automation

✅ **Can Wait:**
- Advanced OCR
- Real CRM integration
- Real credit bureau integration
- Complex underwriting logic

---

## 📝 **Summary**

**What you have:**
- ✅ Complete Flutter app (frontend)
- ✅ Mock backend (for testing)
- ✅ API specifications
- ✅ Data models

**What you need to build:**
1. **FastAPI backend** with chat endpoints
2. **AI integration** (Vertex AI/Gemini)
3. **Agent system** (Master, Sales, Verification, Underwriting)
4. **Database** (PostgreSQL/Cloud SQL)
5. **File storage** (Cloud Storage)
6. **PDF generation** (Sanction letters)

**MVP Timeline:**
- **Week 1**: Basic chat API
- **Week 2**: AI integration
- **Week 3**: Agent workflow
- **Week 4**: File upload & PDFs
- **Week 5**: Polish & deploy

**Start with:** The 1-day minimal backend above, then gradually add features!

