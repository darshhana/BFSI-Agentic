# Complete System Flowchart
## Tata Capital Agentic AI Loan Assistant - End-to-End Flow

---

## 🔄 Complete User Journey Flowchart

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         START: User Arrives at Platform                     │
└─────────────────────────────────────────────────────────────────────────────┘
                                    │
                                    ▼
                    ┌───────────────────────────────┐
                    │  User Opens Chat Interface   │
                    │  (Flutter App / Web)         │
                    └───────────────┬───────────────┘
                                    │
                                    ▼
                    ┌───────────────────────────────┐
                    │  Create/Retrieve Session      │
                    │  - Generate Session ID        │
                    │  - Link Customer ID           │
                    │  - Initialize State: "initial"│
                    └───────────────┬───────────────┘
                                    │
                                    ▼
                    ┌───────────────────────────────┐
                    │  User Sends First Message     │
                    │  e.g., "I need a loan"        │
                    └───────────────┬───────────────┘
                                    │
                                    ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                        MASTER AGENT PROCESSING                               │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                               │
│                    ┌──────────────────────────────┐                         │
│                    │  Master Agent Receives        │                         │
│                    │  Message                      │                         │
│                    └───────────────┬───────────────┘                         │
│                                    │                                         │
│                                    ▼                                         │
│                    ┌──────────────────────────────┐                         │
│                    │  Intent Detection            │                         │
│                    │  - AI-based analysis         │                         │
│                    │  - Keyword matching          │                         │
│                    │  - Context understanding     │                         │
│                    └───────────────┬───────────────┘                         │
│                                    │                                         │
│                                    ▼                                         │
│                    ┌──────────────────────────────┐                         │
│                    │  Check Current State         │                         │
│                    │  State: "initial"            │                         │
│                    └───────────────┬───────────────┘                         │
│                                    │                                         │
│                                    ▼                                         │
│                    ┌──────────────────────────────┐                         │
│                    │  Route to SALES AGENT        │                         │
│                    └───────────────┬───────────────┘                         │
│                                    │                                         │
└────────────────────────────────────┼───────────────────────────────────────┘
                                     │
                                     ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                         PHASE 1: SALES NEGOTIATION                          │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                               │
│                    ┌──────────────────────────────┐                         │
│                    │  SALES AGENT Activated       │                         │
│                    └───────────────┬───────────────┘                         │
│                                    │                                         │
│                                    ▼                                         │
│                    ┌──────────────────────────────┐                         │
│                    │  Extract Loan Amount          │                         │
│                    │  - Parse user message         │                         │
│                    │  - Extract numbers/lakh       │                         │
│                    └───────────────┬───────────────┘                         │
│                                    │                                         │
│                                    ▼                                         │
│                    ┌──────────────────────────────┐                         │
│                    │  Call OFFER MART SERVICE     │                         │
│                    │  - Get pre-approved limit    │                         │
│                    │  - Get interest rates        │                         │
│                    │  - Get tenure options        │                         │
│                    └───────────────┬───────────────┘                         │
│                                    │                                         │
│                                    ▼                                         │
│                    ┌──────────────────────────────┐                         │
│                    │  Calculate EMI                │                         │
│                    │  - For requested amount      │                         │
│                    │  - For different tenures      │                         │
│                    └───────────────┬───────────────┘                         │
│                                    │                                         │
│                                    ▼                                         │
│                    ┌──────────────────────────────┐                         │
│                    │  Generate AI Response         │                         │
│                    │  - Present loan terms        │                         │
│                    │  - Show EMI calculations      │                         │
│                    │  - Ask for confirmation       │                         │
│                    └───────────────┬───────────────┘                         │
│                                    │                                         │
│                                    ▼                                         │
│                    ┌──────────────────────────────┐                         │
│                    │  Update State                 │                         │
│                    │  State: "sales_negotiation"   │                         │
│                    │  Save to Database              │                         │
│                    └───────────────┬───────────────┘                         │
│                                    │                                         │
│                                    ▼                                         │
│                    ┌──────────────────────────────┐                         │
│                    │  Send Response to User        │                         │
│                    │  "I can offer ₹X at Y%..."   │                         │
│                    └───────────────┬───────────────┘                         │
│                                    │                                         │
│                                    ▼                                         │
│                    ┌──────────────────────────────┐                         │
│                    │  User Responds               │                         │
│                    │  "Yes, proceed" / "No"      │                         │
│                    └───────────────┬───────────────┘                         │
│                                    │                                         │
│                    ┌───────────────┴───────────────┐                         │
│                    │                               │                         │
│                    ▼                               ▼                         │
│         ┌──────────────────┐          ┌──────────────────┐                 │
│         │  User Says "Yes" │          │  User Says "No"  │                 │
│         │  or "Proceed"    │          │  or Negotiates   │                 │
│         └─────────┬────────┘          └─────────┬────────┘                 │
│                   │                             │                           │
│                   │                             │                           │
│                   │                             └───► Continue Sales        │
│                   │                                 Negotiation             │
│                   │                                                         │
│                   ▼                                                         │
│         ┌──────────────────────────────┐                                   │
│         │  Master Agent Routes to       │                                   │
│         │  VERIFICATION AGENT           │                                   │
│         └───────────────┬───────────────┘                                   │
│                         │                                                   │
└─────────────────────────┼───────────────────────────────────────────────────┘
                          │
                          ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                      PHASE 2: KYC VERIFICATION                              │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                               │
│                    ┌──────────────────────────────┐                         │
│                    │  VERIFICATION AGENT Activated │                         │
│                    └───────────────┬───────────────┘                         │
│                                    │                                         │
│                                    ▼                                         │
│                    ┌──────────────────────────────┐                         │
│                    │  Call CRM SERVICE            │                         │
│                    │  - verify_kyc(customer_id)  │                         │
│                    │  - Check phone verification  │                         │
│                    │  - Check address verification│                         │
│                    │  - Check document status     │                         │
│                    └───────────────┬───────────────┘                         │
│                                    │                                         │
│                    ┌───────────────┴───────────────┐                         │
│                    │                               │                         │
│                    ▼                               ▼                         │
│         ┌──────────────────┐          ┌──────────────────┐                 │
│         │  KYC Verified ✅  │          │  KYC Failed ❌   │                 │
│         └─────────┬────────┘          └─────────┬────────┘                 │
│                   │                             │                           │
│                   │                             │                           │
│                   │                             ▼                           │
│                   │                  ┌──────────────────────────────┐      │
│                   │                  │  Request Additional Info      │      │
│                   │                  │  - Phone number              │      │
│                   │                  │  - Address                   │      │
│                   │                  │  - Documents                 │      │
│                   │                  └───────────────┬───────────────┘      │
│                   │                                  │                       │
│                   │                                  └───► Retry Verification│
│                   │                                                         │
│                   ▼                                                         │
│         ┌──────────────────────────────┐                                   │
│         │  Update State                 │                                   │
│         │  State: "verification_complete"│                                  │
│         │  Save verification result      │                                   │
│         └───────────────┬───────────────┘                                   │
│                         │                                                   │
│                         ▼                                                   │
│         ┌──────────────────────────────┐                                   │
│         │  Auto-trigger UNDERWRITING    │                                   │
│         │  (Master Agent Routes)        │                                   │
│         └───────────────┬───────────────┘                                   │
│                         │                                                   │
└─────────────────────────┼───────────────────────────────────────────────────┘
                          │
                          ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                      PHASE 3: UNDERWRITING & APPROVAL                        │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                               │
│                    ┌──────────────────────────────┐                         │
│                    │  UNDERWRITING AGENT Activated │                         │
│                    └───────────────┬───────────────┘                         │
│                                    │                                         │
│                                    ▼                                         │
│                    ┌──────────────────────────────┐                         │
│                    │  Call CREDIT BUREAU SERVICE  │                         │
│                    │  - get_credit_score()        │                         │
│                    │  - Get credit history        │                         │
│                    │  - Get pre-approved limit     │                         │
│                    └───────────────┬───────────────┘                         │
│                                    │                                         │
│                                    ▼                                         │
│                    ┌──────────────────────────────┐                         │
│                    │  Evaluate Eligibility         │                         │
│                    │  - Check credit score (≥700) │                         │
│                    │  - Check loan amount limits  │                         │
│                    │  - Apply business rules      │                         │
│                    └───────────────┬───────────────┘                         │
│                                    │                                         │
│                    ┌───────────────┴───────────────┐                         │
│                    │                               │                         │
│                    ▼                               ▼                         │
│         ┌──────────────────┐          ┌──────────────────┐                 │
│         │  APPROVED ✅     │          │  REJECTED ❌     │                 │
│         └─────────┬────────┘          └─────────┬────────┘                 │
│                   │                             │                           │
│                   │                             │                           │
│                   │                             ▼                           │
│                   │                  ┌──────────────────────────────┐      │
│                   │                  │  Send Rejection Message       │      │
│                   │                  │  - Explain reason             │      │
│                   │                  │  - Suggest improvements      │      │
│                   │                  │  - Offer alternatives         │      │
│                   │                  └───────────────┬───────────────┘      │
│                   │                                  │                       │
│                   │                                  ▼                       │
│                   │                  ┌──────────────────────────────┐      │
│                   │                  │  Update State: "rejected"     │      │
│                   │                  │  Save to Database            │      │
│                   │                  └───────────────┬───────────────┘      │
│                   │                                  │                       │
│                   │                                  ▼                       │
│                   │                  ┌──────────────────────────────┐      │
│                   │                  │  END: Rejection Flow          │      │
│                   │                  └───────────────────────────────┘      │
│                   │                                                         │
│                   ▼                                                         │
│         ┌──────────────────────────────┐                                   │
│         │  Create Application Record    │                                   │
│         │  - application_id             │                                   │
│         │  - loan_amount, tenure        │                                   │
│         │  - interest_rate, EMI         │                                   │
│         │  - status: "approved"         │                                   │
│         └───────────────┬───────────────┘                                   │
│                         │                                                   │
│                         ▼                                                   │
│         ┌──────────────────────────────┐                                   │
│         │  Determine Approval Type      │                                   │
│         │  - instant (score ≥750)       │                                   │
│         │  - standard (score ≥720)      │                                   │
│         │  - manual_review (score <720) │                                   │
│         └───────────────┬───────────────┘                                   │
│                         │                                                   │
│                         ▼                                                   │
│         ┌──────────────────────────────┐                                   │
│         │  Update State                 │                                   │
│         │  State: "approved"             │                                   │
│         │  Save to Database              │                                   │
│         └───────────────┬───────────────┘                                   │
│                         │                                                   │
│                         ▼                                                   │
│         ┌──────────────────────────────┐                                   │
│         │  Call PDF SERVICE            │                                   │
│         │  - Generate sanction letter  │                                   │
│         │  - Include loan details       │                                   │
│         │  - Save to storage            │                                   │
│         └───────────────┬───────────────┘                                   │
│                         │                                                   │
│                         ▼                                                   │
│         ┌──────────────────────────────┐                                   │
│         │  Update Application           │                                   │
│         │  - sanction_letter_url       │                                   │
│         │  - approved_at timestamp      │                                   │
│         └───────────────┬───────────────┘                                   │
│                         │                                                   │
│                         ▼                                                   │
│         ┌──────────────────────────────┐                                   │
│         │  Send Approval Message       │                                   │
│         │  - Congratulations           │                                   │
│         │  - Loan details summary      │                                   │
│         │  - Application ID            │                                   │
│         │  - Download link for letter   │                                   │
│         └───────────────┬───────────────┘                                   │
│                         │                                                   │
└─────────────────────────┼───────────────────────────────────────────────────┘
                          │
                          ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                         PHASE 4: SANCTION LETTER                            │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                               │
│                    ┌──────────────────────────────┐                         │
│                    │  User Requests Sanction Letter│                         │
│                    │  (via API or UI button)      │                         │
│                    └───────────────┬───────────────┘                         │
│                                    │                                         │
│                                    ▼                                         │
│                    ┌──────────────────────────────┐                         │
│                    │  Check if PDF Exists         │                         │
│                    │  - If yes: Return URL        │                         │
│                    │  - If no: Generate PDF       │                         │
│                    └───────────────┬───────────────┘                         │
│                                    │                                         │
│                                    ▼                                         │
│                    ┌──────────────────────────────┐                         │
│                    │  User Downloads PDF          │                         │
│                    │  - View in app              │                         │
│                    │  - Save to device           │                         │
│                    └───────────────┬───────────────┘                         │
│                                    │                                         │
└────────────────────────────────────┼───────────────────────────────────────┘
                                     │
                                     ▼
                    ┌───────────────────────────────┐
                    │  END: Successful Loan Approval│
                    │  - Application complete        │
                    │  - Sanction letter generated   │
                    │  - User can proceed            │
                    └───────────────────────────────┘
```

---

## 🔀 Decision Points & Error Handling

### **Decision Point 1: Loan Amount Validation**
```
User requests amount
    │
    ▼
Is amount ≤ 2x pre-approved limit?
    │
    ├─ YES → Proceed with terms
    └─ NO → Suggest lower amount, renegotiate
```

### **Decision Point 2: KYC Verification**
```
KYC Check
    │
    ├─ Verified → Proceed to underwriting
    └─ Failed → Request additional documents/info
```

### **Decision Point 3: Credit Score Evaluation**
```
Credit Score Check
    │
    ├─ Score ≥ 700 → Evaluate further
    └─ Score < 700 → Reject (below minimum)
```

### **Decision Point 4: Approval Type**
```
Approval Decision
    │
    ├─ Score ≥ 750 & Amount ≤ Pre-approved → Instant Approval
    ├─ Score ≥ 720 → Standard Approval
    └─ Score < 720 → Manual Review Required
```

---

## 📊 State Transitions

```
initial
  │
  ▼
sales_negotiation
  │
  ▼
verification
  │
  ▼
verification_complete
  │
  ▼
underwriting / underwriting_in_progress
  │
  ├─► approved
  └─► rejected
```

---

## 🔄 Parallel Processes

### **File Upload Flow (Parallel to Chat)**
```
User uploads salary slip
    │
    ▼
File validation (size, type)
    │
    ▼
Store in storage service
    │
    ▼
Extract data (OCR - future)
    │
    ▼
Update application metadata
```

### **Status Check Flow (Background)**
```
User checks application status
    │
    ▼
Query database for application
    │
    ▼
Get workflow steps
    │
    ▼
Calculate progress percentage
    │
    ▼
Return status to user
```

---

## ⚡ Real-time Updates

```
User sends message
    │
    ▼
Backend processes (async)
    │
    ▼
Update database
    │
    ▼
WebSocket push to frontend
    │
    ▼
UI updates in real-time
    │
    ▼
Show typing indicator
    │
    ▼
Display response
```

---

## 🎯 Key Metrics Tracked

1. **Time to First Response**: < 3 seconds
2. **Total Processing Time**: 3-5 minutes end-to-end
3. **Workflow Completion Rate**: Tracked per step
4. **Approval Rate**: Based on credit scores
5. **User Drop-off Points**: Identify bottlenecks

---

**Note**: This flowchart represents the complete end-to-end journey from initial inquiry to loan approval and sanction letter generation, with all decision points, error handling, and state transitions clearly mapped.

