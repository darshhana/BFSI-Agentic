# System Architecture Diagram
## Tata Capital Agentic AI Loan Assistant

---

## 🏗️ Complete System Architecture

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                           CLIENT LAYER (Frontend)                            │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                               │
│  ┌──────────────────┐         ┌──────────────────┐                          │
│  │  Flutter Mobile  │         │   Web Interface  │                          │
│  │      App         │         │   (Streamlit)    │                          │
│  │                  │         │                  │                          │
│  │  - Chat UI       │         │  - Chat Widget   │                          │
│  │  - File Upload   │         │  - Dashboard     │                          │
│  │  - Loan Details  │         │  - Analytics     │                          │
│  └────────┬─────────┘         └────────┬─────────┘                          │
│           │                            │                                     │
│           └────────────┬───────────────┘                                     │
│                        │                                                     │
│                        ▼                                                     │
└────────────────────────┼─────────────────────────────────────────────────────┘
                         │
                         │ HTTPS/REST API
                         │ WebSocket (Real-time)
                         │
┌────────────────────────┼─────────────────────────────────────────────────────┐
│                        ▼                                                      │
│              ┌─────────────────────┐                                         │
│              │   API GATEWAY       │                                         │
│              │   (FastAPI)         │                                         │
│              │                     │                                         │
│              │  - CORS Middleware  │                                         │
│              │  - Authentication   │                                         │
│              │  - Rate Limiting    │                                         │
│              └──────────┬──────────┘                                         │
│                         │                                                     │
├─────────────────────────┼─────────────────────────────────────────────────────┤
│                         │                                                     │
│                         ▼                                                     │
│              ┌─────────────────────┐                                         │
│              │   MASTER AGENT      │                                         │
│              │   (Orchestrator)    │                                         │
│              │                     │                                         │
│              │  - Intent Detection │                                         │
│              │  - State Management │                                         │
│              │  - Agent Routing   │                                         │
│              │  - Workflow Control │                                         │
│              └──────────┬──────────┘                                         │
│                         │                                                     │
│         ┌───────────────┼───────────────┐                                    │
│         │               │               │                                    │
│         ▼               ▼               ▼                                    │
│  ┌─────────────┐ ┌─────────────┐ ┌─────────────┐                           │
│  │ SALES AGENT │ │VERIFICATION │ │UNDERWRITING │                           │
│  │             │ │   AGENT     │ │   AGENT     │                           │
│  │ - Loan      │ │             │ │             │                           │
│  │   Inquiry   │ │ - KYC       │ │ - Credit    │                           │
│  │ - Terms     │ │   Verify    │ │   Score     │                           │
│  │   Negotiate │ │ - Document  │ │ - Approval  │                           │
│  │ - EMI Calc  │ │   Check     │ │   Decision  │                           │
│  └──────┬──────┘ └──────┬──────┘ └──────┬──────┘                           │
│         │               │               │                                    │
└─────────┼───────────────┼───────────────┼────────────────────────────────────┘
          │               │               │
          │               │               │
┌─────────┼───────────────┼───────────────┼────────────────────────────────────┐
│         │               │               │                                    │
│         ▼               ▼               ▼                                    │
│  ┌─────────────────────────────────────────────────────┐                    │
│  │              SERVICE LAYER                           │                    │
│  ├─────────────────────────────────────────────────────┤                    │
│  │                                                       │                    │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────┐ │                    │
│  │  │ AI SERVICE   │  │ CRM SERVICE  │  │  CREDIT  │ │                    │
│  │  │             │  │              │  │  BUREAU  │ │                    │
│  │  │ - Vertex AI │  │ - KYC Verify │  │  SERVICE │ │                    │
│  │  │ - Gemini    │  │ - Customer   │  │          │ │                    │
│  │  │ - LLM Calls │  │   Data       │  │ - Score  │ │                    │
│  │  └──────────────┘  └──────┬───────┘  │ - History│ │                    │
│  │                           │          └──────┬───┘ │                    │
│  │                           │                 │     │                    │
│  │  ┌──────────────┐  ┌──────▼───────┐  ┌─────▼───┐ │                    │
│  │  │ OFFER MART   │  │   STORAGE    │  │   PDF   │ │                    │
│  │  │   SERVICE    │  │   SERVICE    │  │ SERVICE │ │                    │
│  │  │             │  │              │  │         │ │                    │
│  │  │ - Pre-approv│  │ - File Store │  │ - Letter│ │                    │
│  │  │ - Interest  │  │ - Documents  │  │ - Report│ │                    │
│  │  │   Rates     │  │ - Salary     │  │ - Forms │ │                    │
│  │  │ - EMI Calc  │  │   Slips     │  │         │ │                    │
│  │  └──────────────┘  └──────────────┘  └─────────┘ │                    │
│  │                                                   │                    │
│  └───────────────────────────────────────────────────┘                    │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
          │
          │
┌─────────┼─────────────────────────────────────────────────────────────────────┐
│         │                                                                     │
│         ▼                                                                     │
│  ┌─────────────────────────────────────────────────────┐                    │
│  │              DATA LAYER                              │                    │
│  ├─────────────────────────────────────────────────────┤                    │
│  │                                                       │                    │
│  │  ┌─────────────────────────────────────────────┐   │                    │
│  │  │         SQLite Database                      │   │                    │
│  │  │  (Production: PostgreSQL/MySQL)              │   │                    │
│  │  │                                              │   │                    │
│  │  │  Tables:                                     │   │                    │
│  │  │  - sessions (chat sessions)                  │   │                    │
│  │  │  - messages (conversation history)           │   │                    │
│  │  │  - applications (loan applications)          │   │                    │
│  │  │  - workflow_steps (process tracking)        │   │                    │
│  │  └─────────────────────────────────────────────┘   │                    │
│  │                                                       │                    │
│  │  ┌─────────────────────────────────────────────┐   │                    │
│  │  │         File Storage                         │   │                    │
│  │  │  (Local/Cloud: S3/GCS)                      │   │                    │
│  │  │                                              │   │                    │
│  │  │  Folders:                                    │   │                    │
│  │  │  - salary_slips/                            │   │                    │
│  │  │  - sanction_letters/                        │   │                    │
│  │  │  - documents/                               │   │                    │
│  │  └─────────────────────────────────────────────┘   │                    │
│  │                                                       │                    │
│  └─────────────────────────────────────────────────────┘                    │
│                                                                               │
└─────────────────────────────────────────────────────────────────────────────┘
          │
          │
┌─────────┼─────────────────────────────────────────────────────────────────────┐
│         │                                                                     │
│         ▼                                                                     │
│  ┌─────────────────────────────────────────────────────┐                    │
│  │         EXTERNAL INTEGRATIONS                        │                    │
│  ├─────────────────────────────────────────────────────┤                    │
│  │                                                       │                    │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────┐ │                    │
│  │  │   CRM APIs   │  │   Credit     │  │  Offer   │ │                    │
│  │  │             │  │   Bureau     │  │  Engine  │ │                    │
│  │  │ - Signzy    │  │   APIs      │  │          │ │                    │
│  │  │ - IDfy      │  │             │  │ - Internal│ │                    │
│  │  │ - Karza     │  │ - CIBIL     │  │   System │ │                    │
│  │  │ - Onfido    │  │ - Experian  │  │ - Pricing│ │                    │
│  │  └──────────────┘  │ - Equifax  │  │   Engine │ │                    │
│  │                    │ - CRIF     │  └──────────┘ │                    │
│  │                    └──────────────┘              │                    │
│  │                                                   │                    │
│  └───────────────────────────────────────────────────┘                    │
│                                                                               │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## 🔧 Component Details

### **1. Client Layer**
- **Flutter Mobile App**: Cross-platform mobile application
- **Web Interface**: Streamlit-based web dashboard
- **Communication**: REST API + WebSocket for real-time updates

### **2. API Gateway (FastAPI)**
- **Endpoints**:
  - `/api/v1/chat/message` - Main chat endpoint
  - `/api/v1/chat/status/{session_id}` - Get workflow status
  - `/api/v1/chat/history/{session_id}` - Conversation history
  - `/api/v1/applications/{application_id}` - Application details
  - `/api/v1/upload/salary-slip` - File upload
  - `/api/v1/sanction-letter/{application_id}` - PDF generation
- **Middleware**: CORS, Authentication, Rate Limiting

### **3. Master Agent (Orchestrator)**
- **Responsibilities**:
  - Intent detection using AI
  - State management (initial → sales → verification → underwriting → approved)
  - Dynamic agent routing based on conversation context
  - Workflow orchestration

### **4. Worker Agents**

#### **Sales Agent**
- Handles loan inquiries
- Negotiates loan terms
- Calculates EMI
- Fetches pre-approved offers from Offer Mart

#### **Verification Agent**
- KYC verification via CRM Service
- Document validation
- Customer data verification

#### **Underwriting Agent**
- Credit score retrieval from Credit Bureau
- Eligibility evaluation
- Approval/rejection decision
- Application creation

### **5. Service Layer**

#### **AI Service**
- Integration with Vertex AI / Gemini
- LLM-powered text generation
- Intent detection
- Fallback to mock responses if unavailable

#### **CRM Service**
- Customer data management
- KYC verification
- Integration with Signzy/IDfy/Karza (production)

#### **Credit Bureau Service**
- Credit score retrieval
- Credit history analysis
- Integration with CIBIL/Experian/Equifax (production)

#### **Offer Mart Service**
- Pre-approved loan offers
- Interest rate calculation
- EMI computation
- Product catalog

#### **Storage Service**
- File upload handling
- Document storage (local/cloud)
- Salary slip management

#### **PDF Service**
- Sanction letter generation
- ReportLab-based PDF creation
- Document formatting

### **6. Data Layer**

#### **Database (SQLite/PostgreSQL)**
- **sessions**: Chat session management
- **messages**: Conversation history
- **applications**: Loan application records
- **workflow_steps**: Process tracking

#### **File Storage**
- Local filesystem (development)
- Cloud storage: S3/GCS (production)
- Organized folders for different document types

### **7. External Integrations**

#### **CRM Providers**
- Signzy, IDfy, Karza, Onfido
- KYC and identity verification

#### **Credit Bureaus**
- CIBIL, Experian, Equifax, CRIF High Mark
- Credit score and history

#### **Internal Systems**
- Offer Mart (loan engine)
- Pricing engine
- Product catalog

---

## 🔄 Data Flow

### **Request Flow:**
```
User Message → Flutter App → FastAPI → Master Agent → 
Intent Detection → Route to Worker Agent → Service Layer → 
External APIs → Database → Response → User
```

### **Workflow States:**
```
initial → sales_negotiation → verification → 
underwriting → approved/rejected
```

---

## 🛡️ Security & Compliance

- **Authentication**: JWT-based API authentication
- **PII Masking**: Sensitive data protection
- **HTTPS**: Encrypted communication
- **Rate Limiting**: API abuse prevention
- **Data Privacy**: GDPR/DPDP compliance ready

---

## 📊 Scalability Features

- **Microservices Architecture**: Independent agent services
- **Async Processing**: Non-blocking operations
- **Database Indexing**: Optimized queries
- **Caching**: Redis (production)
- **Load Balancing**: Horizontal scaling ready
- **Message Queue**: Async message processing

---

## 🚀 Deployment Architecture

### **Development:**
- Local SQLite database
- Local file storage
- Mock external APIs

### **Production:**
- Cloud database (PostgreSQL/MySQL)
- Cloud storage (S3/GCS)
- Real external API integrations
- Containerized deployment (Docker)
- Cloud hosting (GCP/AWS/Azure)

---

## 📈 Monitoring & Logging

- **Health Checks**: `/health` endpoint
- **Service Status**: Real-time service availability
- **Error Tracking**: Comprehensive error logging
- **Performance Metrics**: Response time tracking
- **Workflow Analytics**: Process completion rates

---

**Note**: This architecture supports both MVP (mock data) and production (real APIs) deployments with seamless switching via environment variables.
