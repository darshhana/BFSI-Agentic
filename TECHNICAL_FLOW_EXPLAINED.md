# Technical Flow: Step-by-Step Explanation
## How Each Component Works Together

---

## 🎬 Complete User Journey: Technical Breakdown

### **Scenario: Customer Gets Instant Approval**

---

## Step 1: App Launch & Connection

### What User Does:
- Opens Flutter app on phone
- Sees welcome screen
- Taps "Start Chat"

### What Happens Technically:

```
┌─────────────┐
│ Flutter App │
└──────┬──────┘
       │
       │ 1. App initializes
       │    - Loads UI components
       │    - Sets up HTTP client
       │    - Connects to GCP API
       │
       ▼
┌─────────────────────┐
│ GCP API Gateway     │
│ (Cloud Run)         │
└──────┬──────────────┘
       │
       │ 2. API Gateway receives connection
       │    - Validates API key
       │    - Creates new session
       │    - Returns session_id
       │
       ▼
┌─────────────────────┐
│ Cloud SQL           │
│ (PostgreSQL)        │
└─────────────────────┘
       │
       │ 3. Creates new chat_session record
       │    - session_id: "SESSION123"
       │    - customer_id: "CUST001"
       │    - status: "active"
       │
       ▼
┌─────────────────────┐
│ Flutter App         │
│ (Receives response) │
└─────────────────────┘
       │
       │ 4. App displays chat interface
       │    - Shows welcome message
       │    - Ready for user input
```

**Time: < 1 second**

---

## Step 2: User Sends First Message

### What User Does:
- Types: "I need a personal loan"
- Taps send button

### What Happens Technically:

```
┌─────────────┐
│ Flutter App │
└──────┬──────┘
       │
       │ 1. User types message
       │    - Validates input (not empty)
       │    - Shows message in chat UI
       │    - Displays "sending..." indicator
       │
       │ 2. Creates HTTP request
       │    POST https://api.gcp.run.app/api/v1/chat/message
       │    {
       │      "customer_id": "CUST001",
       │      "message": "I need a personal loan",
       │      "session_id": "SESSION123"
       │    }
       │
       ▼
┌─────────────────────┐
│ GCP API Gateway     │
│ (Cloud Run)         │
└──────┬──────────────┘
       │
       │ 3. Receives request
       │    - Validates JSON format
       │    - Checks authentication token
       │    - Rate limiting check (Redis)
       │    - Routes to Master Agent service
       │
       ▼
┌─────────────────────┐
│ Master Agent        │
│ Service             │
│ (Cloud Run)         │
└──────┬──────────────┘
       │
       │ 4. Master Agent processes request
       │    a) Loads conversation history from Cloud SQL
       │    b) Analyzes message intent using AI
       │       - Intent: "loan_request"
       │       - Confidence: 95%
       │    c) Determines next action
       │       - Action: "trigger_sales_agent"
       │    d) Updates workflow state
       │       - State: "sales_negotiation"
       │
       │ 5. Creates task for Sales Agent
       │    {
       │      "task": "sales_negotiation",
       │      "context": {
       │        "customer_id": "CUST001",
       │        "message": "I need a personal loan",
       │        "conversation_history": [...]
       │      }
       │    }
       │
       ▼
┌─────────────────────┐
│ Sales Agent         │
│ Service             │
│ (Cloud Run)         │
└──────┬──────────────┘
       │
       │ 6. Sales Agent receives task
       │    a) Prepares AI prompt:
       │       "You are a sales agent for Tata Capital.
       │        Customer wants a personal loan.
       │        Respond naturally and ask for their name."
       │    
       │    b) Calls Vertex AI (Gemini API)
       │       - Sends prompt
       │       - Waits for AI response
       │       - Receives: "Great! Let me help you with that.
       │                    What's your name?"
       │
       │    c) Returns response to Master Agent
       │
       ▼
┌─────────────────────┐
│ Master Agent        │
│ (Processes response)│
└──────┬──────────────┘
       │
       │ 7. Master Agent:
       │    a) Receives Sales Agent response
       │    b) Saves message to Cloud SQL
       │       - message_id: "MSG001"
       │       - sender: "agent"
       │       - message_text: "Great! Let me help..."
       │       - agent_type: "sales_agent"
       │    c) Updates workflow step
       │    d) Returns response to API Gateway
       │
       ▼
┌─────────────────────┐
│ API Gateway         │
│ (Formats response)  │
└──────┬──────────────┘
       │
       │ 8. API Gateway:
       │    - Formats JSON response
       │    - Adds metadata
       │    - Returns to Flutter app
       │
       ▼
┌─────────────────────┐
│ Flutter App         │
│ (Displays message)  │
└─────────────────────┘
       │
       │ 9. App receives response
       │    - Parses JSON
       │    - Updates chat state
       │    - Displays message in UI
       │    - Hides "sending..." indicator
       │    - Shows message bubble
```

**Time: 2-3 seconds**

---

## Step 3: Sales Agent Negotiates Terms

### What User Does:
- Types: "My name is Rajesh, I want ₹5 lakhs for 36 months"

### What Happens Technically:

```
┌─────────────┐
│ Flutter App │
│ (Sends msg) │
└──────┬──────┘
       │
       ▼
┌─────────────────────┐
│ Master Agent        │
│ (Routes to Sales)   │
└──────┬──────────────┘
       │
       │ 1. Master Agent:
       │    - Recognizes loan details
       │    - Extracts: amount=500000, tenure=36
       │    - Triggers Sales Agent
       │
       ▼
┌─────────────────────┐
│ Sales Agent         │
└──────┬──────────────┘
       │
       │ 2. Sales Agent:
       │    a) Calls Offer Mart API (Cloud Function)
       │       GET /offers/pre-approved/CUST001
       │    
       │    b) Offer Mart Function:
       │       - Queries Cloud SQL
       │       - Returns: pre_approved_limit = 600000
       │       - Returns: interest_rate = 12.5%
       │
       │    c) Calculates EMI:
       │       - Formula: P × r × (1+r)^n / ((1+r)^n - 1)
       │       - Principal: 500000
       │       - Rate: 12.5% / 12 = 1.04% monthly
       │       - Tenure: 36 months
       │       - EMI: ₹16,750
       │
       │    d) Generates AI response:
       │       Prompt: "Customer wants ₹5L for 36 months.
       │                Pre-approved: ₹6L. Offer 12.5% interest.
       │                EMI: ₹16,750. Be persuasive."
       │       AI Response: "Perfect Rajesh! I can offer you
       │                    ₹5,00,000 at 12.5% interest for
       │                    36 months. Your EMI would be
       │                    ₹16,750 per month. Does this
       │                    work for you?"
       │
       │    e) Returns response + loan terms
       │
       ▼
┌─────────────────────┐
│ Master Agent        │
│ (Stores terms)      │
└──────┬──────────────┘
       │
       │ 3. Master Agent:
       │    - Saves loan terms to Cloud SQL
       │      * application_id: "APP001"
       │      * requested_amount: 500000
       │      * tenure_months: 36
       │      * interest_rate: 12.5
       │      * emi: 16750
       │      * status: "pending"
       │
       │    - Returns response to app
       │
       ▼
┌─────────────────────┐
│ Flutter App         │
│ (Shows terms)       │
└─────────────────────┘
       │
       │ 4. App displays:
       │    - Sales Agent message
       │    - Optionally shows loan summary card
```

**Time: 3-4 seconds**

---

## Step 4: Verification Agent Checks KYC

### What User Does:
- Types: "Yes, let's proceed"

### What Happens Technically:

```
┌─────────────┐
│ Flutter App │
│ (User agrees)│
└──────┬──────┘
       │
       ▼
┌─────────────────────┐
│ Master Agent        │
└──────┬──────────────┘
       │
       │ 1. Master Agent:
       │    - Updates state: "sales_completed"
       │    - Triggers Verification Agent
       │    - Shows: "Verifying your details..."
       │
       ▼
┌─────────────────────┐
│ Verification Agent  │
└──────┬──────────────┘
       │
       │ 2. Verification Agent:
       │    a) Calls CRM Server (Cloud Function)
       │       GET /crm/customer/CUST001
       │
       │    b) CRM Function:
       │       - Queries Cloud SQL (customers table)
       │       - Returns customer data:
       │         * phone: "+91-9876543210"
       │         * address: "123 Main St, Mumbai"
       │         * kyc_status: "verified"
       │
       │    c) Verifies details:
       │       - Phone matches: ✓
       │       - Address matches: ✓
       │       - KYC status: verified ✓
       │
       │    d) Returns: verification_status = "verified"
       │
       ▼
┌─────────────────────┐
│ Master Agent        │
│ (Updates workflow)  │
└──────┬──────────────┘
       │
       │ 3. Master Agent:
       │    - Updates workflow step in Cloud SQL
       │      * step: "verification"
       │      * status: "completed"
       │    - Updates state: "verification_completed"
       │    - Triggers Underwriting Agent
       │    - Returns: "Great! I've verified your details.
       │               Now checking your eligibility..."
```

**Time: 1-2 seconds**

---

## Step 5: Underwriting Agent Evaluates

### What Happens Technically:

```
┌─────────────────────┐
│ Master Agent        │
│ (Triggers Underwriting)│
└──────┬──────────────┘
       │
       ▼
┌─────────────────────┐
│ Underwriting Agent │
└──────┬──────────────┘
       │
       │ 1. Underwriting Agent:
       │    a) Calls Credit Bureau API (Cloud Function)
       │       GET /credit-bureau/score/CUST001
       │
       │    b) Credit Bureau Function:
       │       - Queries Cloud SQL (credit_scores table)
       │       - Returns: credit_score = 780
       │
       │    c) Calls Offer Mart API (Cloud Function)
       │       GET /offers/pre-approved/CUST001
       │
       │    d) Offer Mart Function:
       │       - Queries Cloud SQL (pre_approved_limits table)
       │       - Returns: pre_approved_limit = 600000
       │
       │ 2. Evaluates Eligibility:
       │    - Credit Score: 780 ≥ 700 → PASS ✓
       │    - Requested Amount: 500000
       │    - Pre-approved Limit: 600000
       │    - 500000 ≤ 600000 → INSTANT APPROVAL ✓
       │
       │ 3. Updates Application:
       │    - Updates Cloud SQL (loan_applications table)
       │      * status: "approved"
       │      * approval_type: "instant"
       │      * approved_amount: 500000
       │      * approved_at: CURRENT_TIMESTAMP
       │
       │ 4. Returns approval decision to Master Agent
       │
       ▼
┌─────────────────────┐
│ Master Agent        │
│ (Triggers Sanction) │
└──────┬──────────────┘
       │
       │ 5. Master Agent:
       │    - Receives approval
       │    - Updates workflow step
       │    - Triggers Sanction Letter Generator
```

**Time: 2-3 seconds**

---

## Step 6: Sanction Letter Generation

### What Happens Technically:

```
┌─────────────────────┐
│ Master Agent        │
│ (Triggers Generator)│
└──────┬──────────────┘
       │
       ▼
┌─────────────────────┐
│ Sanction Letter     │
│ Generator Service   │
└──────┬──────────────┘
       │
       │ 1. Generator Service:
       │    a) Fetches all data from Cloud SQL:
       │       - Customer details (name, address)
       │       - Loan details (amount, tenure, interest, EMI)
       │       - Application details
       │
       │    b) Generates PDF:
       │       - Uses pdfkit or puppeteer
       │       - Creates professional document:
       │         * Header: Tata Capital logo
       │         * Title: "Sanction Letter"
       │         * Customer details section
       │         * Loan terms section
       │         * Terms & conditions
       │         * Signature section
       │
       │    c) Uploads PDF to Cloud Storage:
       │       - Bucket: "sanction-letters"
       │       - File name: "APP001_sanction_letter.pdf"
       │       - Makes file publicly accessible
       │       - Gets public URL:
       │         "https://storage.googleapis.com/
       │          sanction-letters/APP001.pdf"
       │
       │    d) Updates Cloud SQL:
       │       - Creates record in sanction_letters table
       │       - Stores PDF URL
       │
       │    e) Returns URL to Master Agent
       │
       ▼
┌─────────────────────┐
│ Master Agent        │
│ (Final response)    │
└──────┬──────────────┘
       │
       │ 2. Master Agent:
       │    - Updates workflow step: "sanction_letter_completed"
       │    - Updates session status: "completed"
       │    - Generates final message using AI:
       │      "🎉 Congratulations Rajesh! Your loan of
       │       ₹5,00,000 has been approved. Your EMI will
       │       be ₹16,750 per month for 36 months.
       │       Download your sanction letter here."
       │
       │    - Returns response with:
       │      * Approval message
       │      * Loan summary
       │      * Sanction letter URL
       │
       ▼
┌─────────────────────┐
│ Flutter App         │
│ (Shows approval)    │
└─────────────────────┘
       │
       │ 3. App receives response:
       │    - Displays success message
       │    - Shows loan details card
       │    - Displays "Download Sanction Letter" button
       │    - Updates UI state
```

**Time: 3-5 seconds**

---

## Step 7: User Downloads Sanction Letter

### What User Does:
- Taps "Download Sanction Letter" button

### What Happens Technically:

```
┌─────────────┐
│ Flutter App │
│ (User taps) │
└──────┬──────┘
       │
       │ 1. App:
       │    - Gets PDF URL from response
       │    - Shows loading indicator
       │    - Downloads PDF from Cloud Storage
       │
       ▼
┌─────────────────────┐
│ Cloud Storage       │
│ (GCP)               │
└──────┬──────────────┘
       │
       │ 2. Cloud Storage:
       │    - Validates request
       │    - Serves PDF file
       │    - Returns file stream
       │
       ▼
┌─────────────────────┐
│ Flutter App         │
│ (Displays PDF)      │
└─────────────────────┘
       │
       │ 3. App:
       │    - Receives PDF file
       │    - Saves to device storage
       │    - Opens PDF viewer
       │    - User can view, save, share
       │
       │ 4. Updates download count in Cloud SQL
```

**Time: 2-3 seconds**

---

## 📊 Complete Timeline

```
User Action              Backend Process                    Time
─────────────────────────────────────────────────────────────────
Opens App         →      Connection & Session Creation       < 1s
─────────────────────────────────────────────────────────────────
Types Message     →      Master Agent → Sales Agent          2-3s
                         → AI Response
─────────────────────────────────────────────────────────────────
Provides Details  →      Sales Agent → Offer Mart            3-4s
                         → EMI Calculation → AI Response
─────────────────────────────────────────────────────────────────
Agrees to Terms   →      Verification Agent → CRM            1-2s
                         → KYC Check
─────────────────────────────────────────────────────────────────
(Waiting)         →      Underwriting Agent → Credit Bureau  2-3s
                         → Offer Mart → Evaluation
─────────────────────────────────────────────────────────────────
(Waiting)         →      Sanction Letter Generator           3-5s
                         → PDF Creation → Cloud Storage
─────────────────────────────────────────────────────────────────
Downloads Letter  →      Cloud Storage → File Download      2-3s
─────────────────────────────────────────────────────────────────
TOTAL TIME: ~15-20 seconds from start to sanction letter
```

---

## 🔄 Alternative Flow: Salary Slip Required

### What's Different:

```
Underwriting Agent evaluates:
  - Credit Score: 750 ✓
  - Pre-approved: 300000
  - Requested: 500000
  - 500000 ≤ 2×300000 (600000) → Salary slip needed

Master Agent:
  - Returns: "I need your latest salary slip to proceed"
  - Updates state: "salary_slip_pending"

User uploads file:
  - Flutter app uploads to Cloud Storage
  - Backend receives file
  - OCR/AI extracts salary: ₹40,000
  - Calculates: EMI ₹16,750 / Salary ₹40,000 = 41.8%
  - 41.8% ≤ 50% → APPROVED
  - Triggers Sanction Letter Generator
```

**Additional Time: +10-15 seconds for file upload and processing**

---

## 🔄 Alternative Flow: Rejection

### What's Different:

```
Underwriting Agent evaluates:
  - Credit Score: 650 ✗ (< 700)
  OR
  - Requested: 500000 > 2×200000 (400000) ✗

Master Agent:
  - Updates status: "rejected"
  - Generates rejection message using AI:
    "I'm sorry, but we cannot approve your loan
     application at this time. Your credit score
     is 650, which is below our minimum requirement
     of 700. Here are some tips to improve..."
  - Returns rejection message
  - Ends conversation

Flutter App:
  - Shows rejection screen
  - Displays reason
  - Shows helpful next steps
```

**Time: Same as approval flow, but ends at rejection**

---

## 🎯 Key Technical Points

### 1. **State Management**
- All state stored in Cloud SQL
- Master Agent tracks workflow progress
- Flutter app polls or uses WebSocket for updates

### 2. **Agent Communication**
- Direct HTTP calls (fast, synchronous)
- Pub/Sub messages (async, for long tasks)
- Shared database (single source of truth)

### 3. **AI Integration**
- Each agent uses Vertex AI (Gemini) or OpenAI
- Context-aware prompts
- Maintains conversation history
- Natural language responses

### 4. **Error Handling**
- Network failures → Retry with exponential backoff
- API errors → User-friendly messages
- Timeouts → Clear feedback
- Database errors → Logged and handled gracefully

### 5. **Performance**
- Caching with Redis
- Database indexes for fast queries
- Async processing where possible
- Optimized API calls

---

This is how everything works together technically! 🚀

