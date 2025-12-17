# BFSI Tata Capital - AI-Powered Personal Loan Sales Assistant
## MVP Mobile Application - Comprehensive Project Documentation

---

## Executive Summary

This document outlines the complete design, architecture, and implementation plan for an AI-driven conversational loan sales assistant mobile application. The solution uses a Master Agent (orchestrator) that coordinates multiple Worker AI agents to handle the end-to-end personal loan sales process from initial conversation to sanction letter generation.

**Key Features:**
- Conversational AI chatbot with human-like sales approach
- Multi-agent orchestration system
- Automated KYC verification
- Credit score-based underwriting
- Dynamic loan approval workflow
- PDF sanction letter generation

---

## Table of Contents

1. [System Architecture](#1-system-architecture)
2. [Agent Orchestration Flow](#2-agent-orchestration-flow)
3. [Mobile Application Wireframes](#3-mobile-application-wireframes)
4. [User Journey & Flow](#4-user-journey--flow)
5. [Data Models & APIs](#5-data-models--apis)
6. [Technical Stack](#6-technical-stack)
7. [Implementation Roadmap](#7-implementation-roadmap)
8. [Edge Cases & Error Handling](#8-edge-cases--error-handling)
9. [PPT Slide Structure](#9-ppt-slide-structure)

---

## 1. System Architecture

### 1.1 High-Level Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                    Mobile Application (React Native/Flutter)    │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │              Chat Interface UI                           │  │
│  │  - Message bubbles                                        │  │
│  │  - File upload (salary slip)                             │  │
│  │  - Loan details display                                   │  │
│  └──────────────────────────────────────────────────────────┘  │
└────────────────────────────┬────────────────────────────────────┘
                             │
                             │ HTTPS/REST API
                             │
┌────────────────────────────▼────────────────────────────────────┐
│              Backend API Gateway (Node.js/Python)                │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │         Master Agent (Orchestrator)                       │  │
│  │  - Conversation management                                │  │
│  │  - Agent coordination                                     │  │
│  │  - Workflow orchestration                                 │  │
│  │  - State management                                       │  │
│  └──────────────────────────────────────────────────────────┘  │
│                                                                  │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐          │
│  │ Sales Agent  │  │ Verification │  │Underwriting  │          │
│  │              │  │    Agent     │  │    Agent     │          │
│  └──────────────┘  └──────────────┘  └──────────────┘          │
│                                                                  │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │      Sanction Letter Generator Agent                      │  │
│  └──────────────────────────────────────────────────────────┘  │
└────────────────────────────┬────────────────────────────────────┘
                             │
        ┌────────────────────┼────────────────────┐
        │                    │                    │
┌───────▼──────┐   ┌─────────▼─────────┐  ┌─────▼──────┐
│  CRM Server  │   │  Credit Bureau    │  │ Offer Mart │
│  (Mock API)  │   │    (Mock API)     │  │ (Mock API) │
│              │   │                   │  │            │
│ - KYC Data   │   │ - Credit Scores   │  │ - Pre-approved│
│ - Customer   │   │ - Credit History  │  │   Limits    │
│   Details    │   │                   │  │            │
└──────────────┘   └───────────────────┘  └────────────┘
```

### 1.2 Component Breakdown

#### **Mobile Application Layer**
- **Platform**: React Native (cross-platform) or Flutter
- **Key Components**:
  - Chat Interface Component
  - File Upload Component
  - Loan Details Display Component
  - Loading/Progress Indicators
  - Error Handling UI

#### **Backend Services Layer**
- **API Gateway**: Express.js (Node.js) or FastAPI (Python)
- **Master Agent Service**: 
  - Conversation state management
  - Agent routing logic
  - Workflow orchestration engine
- **Worker Agent Services**:
  - Sales Agent Service
  - Verification Agent Service
  - Underwriting Agent Service
  - Sanction Letter Generator Service

#### **External Services (Mock)**
- **CRM Server**: Customer KYC data storage
- **Credit Bureau API**: Credit score retrieval
- **Offer Mart Server**: Pre-approved loan limits

#### **AI/ML Layer**
- **LLM Integration**: OpenAI GPT-4, Anthropic Claude, or open-source alternatives (Llama 3)
- **Conversation Management**: LangChain or similar framework
- **Agent Framework**: LangGraph, AutoGen, or custom orchestration

---

## 2. Agent Orchestration Flow

### 2.1 Master Agent Workflow

```
START
  │
  ├─► Greet Customer
  │   └─► "Hi! I'm your personal loan assistant..."
  │
  ├─► Identify Customer Intent
  │   └─► Understand loan requirement
  │
  ├─► Trigger Sales Agent
  │   ├─► Discuss loan amount
  │   ├─► Discuss tenure
  │   ├─► Discuss interest rates
  │   └─► Negotiate terms
  │
  ├─► Trigger Verification Agent
  │   ├─► Fetch customer data from CRM
  │   ├─► Verify phone number
  │   └─► Verify address
  │
  ├─► Trigger Underwriting Agent
  │   ├─► Fetch credit score from Credit Bureau
  │   ├─► Check pre-approved limit from Offer Mart
  │   ├─► Evaluate eligibility
  │   │   ├─► Case 1: Amount ≤ Pre-approved → Instant Approval
  │   │   ├─► Case 2: Amount ≤ 2× Pre-approved → Request Salary Slip
  │   │   └─► Case 3: Amount > 2× Pre-approved OR Credit < 700 → Reject
  │   └─► If salary slip needed:
  │       ├─► Request upload from customer
  │       ├─► Validate EMI ≤ 50% of salary
  │       └─► Approve/Reject
  │
  ├─► If Approved:
  │   └─► Trigger Sanction Letter Generator
  │       ├─► Generate PDF with loan details
  │       └─► Send to customer
  │
  └─► End Conversation
```

### 2.2 Agent Communication Protocol

**Master Agent → Worker Agent Communication:**
```json
{
  "task": "sales_negotiation",
  "context": {
    "customer_id": "CUST001",
    "conversation_history": [...],
    "customer_intent": "personal_loan",
    "preliminary_amount": 500000
  },
  "expected_output": {
    "loan_amount": "number",
    "tenure": "number",
    "interest_rate": "number",
    "customer_agreement": "boolean"
  }
}
```

**Worker Agent → Master Agent Response:**
```json
{
  "agent_id": "sales_agent",
  "status": "completed",
  "result": {
    "loan_amount": 500000,
    "tenure": 36,
    "interest_rate": 12.5,
    "customer_agreement": true
  },
  "next_action": "verification"
}
```

### 2.3 State Machine

```
States:
1. INITIAL_GREETING
2. SALES_NEGOTIATION
3. VERIFICATION_IN_PROGRESS
4. UNDERWRITING_IN_PROGRESS
5. SALARY_SLIP_PENDING (conditional)
6. APPROVED
7. REJECTED
8. SANCTION_LETTER_GENERATED
9. CONVERSATION_ENDED
```

---

## 3. Mobile Application Wireframes

### 3.1 Screen 1: Chat Interface (Main Screen)

```
┌─────────────────────────────────────────┐
│  Tata Capital        [Profile Icon]    │
├─────────────────────────────────────────┤
│                                         │
│  ┌─────────────────────────────────┐   │
│  │ 🤖 Hi! I'm your personal loan   │   │
│  │    assistant. How can I help?   │   │
│  └─────────────────────────────────┘   │
│                                         │
│              ┌──────────────────────┐   │
│              │ I need a personal    │   │
│              │ loan of ₹5 lakhs    │   │
│              └──────────────────────┘   │
│                                         │
│  ┌─────────────────────────────────┐   │
│  │ 🤖 Great! Let me help you with  │   │
│  │    that. What's your name?      │   │
│  └─────────────────────────────────┘   │
│                                         │
│              ┌──────────────────────┐   │
│              │ My name is Rajesh   │   │
│              └──────────────────────┘   │
│                                         │
│  ┌─────────────────────────────────┐   │
│  │ 🤖 Perfect Rajesh! I can offer  │   │
│  │    you a loan at 12.5% interest│   │
│  │    for 36 months. Interested?   │   │
│  └─────────────────────────────────┘   │
│                                         │
│              ┌──────────────────────┐   │
│              │ Yes, let's proceed   │   │
│              └──────────────────────┘   │
│                                         │
│  ┌─────────────────────────────────┐   │
│  │ 🤖 Verifying your details...    │   │
│  │    [Loading indicator]          │   │
│  └─────────────────────────────────┘   │
│                                         │
├─────────────────────────────────────────┤
│  [📎] [Type message...]        [Send]   │
└─────────────────────────────────────────┘
```

### 3.2 Screen 2: Loan Details Display

```
┌─────────────────────────────────────────┐
│  ← Back              Loan Summary       │
├─────────────────────────────────────────┤
│                                         │
│  ┌─────────────────────────────────┐   │
│  │  Loan Amount                    │   │
│  │  ₹5,00,000                      │   │
│  └─────────────────────────────────┘   │
│                                         │
│  ┌─────────────────────────────────┐   │
│  │  Interest Rate                  │   │
│  │  12.5% per annum                │   │
│  └─────────────────────────────────┘   │
│                                         │
│  ┌─────────────────────────────────┐   │
│  │  Tenure                         │   │
│  │  36 months                      │   │
│  └─────────────────────────────────┘   │
│                                         │
│  ┌─────────────────────────────────┐   │
│  │  EMI                            │   │
│  │  ₹16,750 per month              │   │
│  └─────────────────────────────────┘   │
│                                         │
│  ┌─────────────────────────────────┐   │
│  │  Status                         │   │
│  │  ✅ Approved                    │   │
│  └─────────────────────────────────┘   │
│                                         │
│         [Download Sanction Letter]      │
│                                         │
└─────────────────────────────────────────┘
```

### 3.3 Screen 3: File Upload (Salary Slip)

```
┌─────────────────────────────────────────┐
│  ← Back        Upload Salary Slip       │
├─────────────────────────────────────────┤
│                                         │
│  ┌─────────────────────────────────┐   │
│  │                                 │   │
│  │      📄 Upload Salary Slip      │   │
│  │                                 │   │
│  │   Please upload your latest     │   │
│  │   salary slip (PDF or Image)    │   │
│  │                                 │   │
│  │        [Choose File]            │   │
│  │                                 │   │
│  └─────────────────────────────────┘   │
│                                         │
│  ┌─────────────────────────────────┐   │
│  │  📎 salary_slip_march_2024.pdf  │   │
│  │  [Remove]                       │   │
│  └─────────────────────────────────┘   │
│                                         │
│         [Submit for Verification]        │
│                                         │
└─────────────────────────────────────────┘
```

### 3.4 Screen 4: Approval/Rejection Status

```
┌─────────────────────────────────────────┐
│  ← Back         Application Status      │
├─────────────────────────────────────────┤
│                                         │
│  ┌─────────────────────────────────┐   │
│  │                                 │   │
│  │         ✅ APPROVED             │   │
│  │                                 │   │
│  │  Congratulations! Your loan     │   │
│  │  application has been approved. │   │
│  │                                 │   │
│  │  Loan Amount: ₹5,00,000         │   │
│  │  Interest Rate: 12.5%           │   │
│  │  Tenure: 36 months              │   │
│  │                                 │   │
│  │  [Download Sanction Letter]     │   │
│  │                                 │   │
│  └─────────────────────────────────┘   │
│                                         │
└─────────────────────────────────────────┘
```

---

## 4. User Journey & Flow

### 4.1 Happy Path (Instant Approval)

```
1. Customer opens app
   ↓
2. Master Agent greets customer
   ↓
3. Customer expresses loan need
   ↓
4. Sales Agent negotiates terms
   - Amount: ₹5,00,000
   - Tenure: 36 months
   - Interest: 12.5%
   ↓
5. Verification Agent checks KYC
   - Phone: Verified ✓
   - Address: Verified ✓
   ↓
6. Underwriting Agent evaluates
   - Credit Score: 780/900 ✓
   - Pre-approved Limit: ₹6,00,000
   - Requested Amount: ₹5,00,000 ≤ Pre-approved ✓
   ↓
7. INSTANT APPROVAL
   ↓
8. Sanction Letter Generator creates PDF
   ↓
9. Customer receives sanction letter
   ↓
10. Conversation ends
```

### 4.2 Path with Salary Slip Requirement

```
1-5. Same as Happy Path
   ↓
6. Underwriting Agent evaluates
   - Credit Score: 750/900 ✓
   - Pre-approved Limit: ₹3,00,000
   - Requested Amount: ₹5,00,000
   - 5,00,000 ≤ 2×3,00,000 (6,00,000) ✓
   ↓
7. Request Salary Slip Upload
   ↓
8. Customer uploads salary slip
   ↓
9. System extracts salary: ₹40,000/month
   - EMI: ₹16,750
   - EMI/Salary: 41.8% ≤ 50% ✓
   ↓
10. APPROVED
   ↓
11. Sanction Letter Generated
   ↓
12. Conversation ends
```

### 4.3 Rejection Path

```
1-5. Same as Happy Path
   ↓
6. Underwriting Agent evaluates
   - Credit Score: 650/900 ✗ (< 700)
   OR
   - Pre-approved Limit: ₹2,00,000
   - Requested Amount: ₹5,00,000
   - 5,00,000 > 2×2,00,000 (4,00,000) ✗
   ↓
7. REJECTION
   ↓
8. Master Agent explains rejection reason
   ↓
9. Conversation ends
```

---

## 5. Data Models & APIs

### 5.1 Customer Data Model

```json
{
  "customer_id": "CUST001",
  "name": "Rajesh Kumar",
  "age": 35,
  "phone": "+91-9876543210",
  "email": "rajesh.kumar@email.com",
  "address": {
    "street": "123 Main Street",
    "city": "Mumbai",
    "state": "Maharashtra",
    "pincode": "400001"
  },
  "current_loans": [
    {
      "type": "home_loan",
      "outstanding_amount": 2500000,
      "emi": 25000
    }
  ],
  "credit_score": 780,
  "pre_approved_personal_loan_limit": 600000,
  "kyc_status": "verified",
  "kyc_verified_date": "2024-01-15"
}
```

### 5.2 Loan Application Model

```json
{
  "application_id": "APP001",
  "customer_id": "CUST001",
  "requested_amount": 500000,
  "tenure_months": 36,
  "interest_rate": 12.5,
  "emi": 16750,
  "status": "approved",
  "approval_date": "2024-03-20",
  "sanction_letter_url": "https://api.example.com/sanction-letters/APP001.pdf",
  "workflow_steps": [
    {
      "step": "sales_negotiation",
      "status": "completed",
      "timestamp": "2024-03-20T10:00:00Z"
    },
    {
      "step": "verification",
      "status": "completed",
      "timestamp": "2024-03-20T10:05:00Z"
    },
    {
      "step": "underwriting",
      "status": "completed",
      "timestamp": "2024-03-20T10:10:00Z"
    },
    {
      "step": "sanction_letter",
      "status": "completed",
      "timestamp": "2024-03-20T10:15:00Z"
    }
  ]
}
```

### 5.3 API Endpoints

#### **Master Agent API**

**POST /api/v1/chat/message**
```json
Request:
{
  "customer_id": "CUST001",
  "message": "I need a personal loan",
  "session_id": "SESSION123"
}

Response:
{
  "session_id": "SESSION123",
  "response": "Great! Let me help you with that. What's your name?",
  "agent_status": "sales_agent_active",
  "next_action": "collect_customer_name"
}
```

**GET /api/v1/chat/status/{session_id}**
```json
Response:
{
  "session_id": "SESSION123",
  "current_state": "underwriting_in_progress",
  "active_agent": "underwriting_agent",
  "progress": 75
}
```

#### **CRM Server API (Mock)**

**GET /api/v1/crm/customer/{customer_id}**
```json
Response:
{
  "customer_id": "CUST001",
  "name": "Rajesh Kumar",
  "phone": "+91-9876543210",
  "address": {
    "street": "123 Main Street",
    "city": "Mumbai",
    "state": "Maharashtra",
    "pincode": "400001"
  },
  "kyc_status": "verified"
}
```

#### **Credit Bureau API (Mock)**

**GET /api/v1/credit-bureau/score/{customer_id}**
```json
Response:
{
  "customer_id": "CUST001",
  "credit_score": 780,
  "score_range": "700-900",
  "last_updated": "2024-03-15",
  "credit_history": {
    "total_loans": 2,
    "active_loans": 1,
    "defaults": 0,
    "payment_history": "excellent"
  }
}
```

#### **Offer Mart API (Mock)**

**GET /api/v1/offers/pre-approved/{customer_id}**
```json
Response:
{
  "customer_id": "CUST001",
  "pre_approved_limit": 600000,
  "interest_rate_range": {
    "min": 11.5,
    "max": 13.5
  },
  "tenure_options": [12, 24, 36, 48, 60],
  "valid_until": "2024-12-31"
}
```

#### **File Upload API**

**POST /api/v1/upload/salary-slip**
```json
Request: (multipart/form-data)
{
  "customer_id": "CUST001",
  "application_id": "APP001",
  "file": <binary>
}

Response:
{
  "upload_id": "UPLOAD001",
  "file_url": "https://storage.example.com/salary-slips/UPLOAD001.pdf",
  "extracted_salary": 40000,
  "verification_status": "pending"
}
```

#### **Sanction Letter API**

**GET /api/v1/sanction-letter/{application_id}**
```json
Response:
{
  "application_id": "APP001",
  "sanction_letter_url": "https://storage.example.com/sanction-letters/APP001.pdf",
  "generated_at": "2024-03-20T10:15:00Z",
  "download_expires_at": "2024-04-20T10:15:00Z"
}
```

---

## 6. Technical Stack

### 6.1 Mobile Application

**Recommended: React Native**
- **Framework**: React Native 0.72+
- **State Management**: Redux Toolkit or Zustand
- **UI Components**: React Native Paper or NativeBase
- **Chat UI**: react-native-gifted-chat
- **File Upload**: react-native-document-picker
- **PDF Viewer**: react-native-pdf
- **HTTP Client**: Axios
- **WebSocket**: Socket.io-client (for real-time chat)

**Alternative: Flutter**
- **Framework**: Flutter 3.0+
- **State Management**: Provider or Riverpod
- **UI Components**: Material Design 3
- **Chat UI**: flutter_chat_ui
- **File Upload**: file_picker
- **PDF Viewer**: flutter_pdfview
- **HTTP Client**: Dio

### 6.2 Backend Services

**Recommended: Node.js**
- **Runtime**: Node.js 18+
- **Framework**: Express.js or Fastify
- **AI/LLM**: LangChain.js or OpenAI SDK
- **Agent Framework**: Custom orchestration or LangGraph
- **Database**: PostgreSQL or MongoDB
- **Caching**: Redis
- **Queue**: Bull (Redis-based)
- **PDF Generation**: pdfkit or puppeteer
- **File Storage**: AWS S3 or local storage

**Alternative: Python**
- **Framework**: FastAPI
- **AI/LLM**: LangChain or LlamaIndex
- **Agent Framework**: LangGraph or AutoGen
- **Database**: PostgreSQL with SQLAlchemy
- **Caching**: Redis
- **Queue**: Celery
- **PDF Generation**: ReportLab or WeasyPrint
- **File Storage**: AWS S3 or local storage

### 6.3 AI/ML Components

- **LLM Provider Options**:
  - OpenAI GPT-4 (premium, best quality)
  - Anthropic Claude 3 (premium, good quality)
  - Llama 3 (open-source, self-hosted)
  - Mistral AI (good balance)
  
- **Agent Framework**:
  - LangChain/LangGraph (Python/JS)
  - AutoGen (Microsoft)
  - Custom orchestration with state machine

### 6.4 Mock Services

- **CRM Server**: Simple Express.js/FastAPI server with JSON data
- **Credit Bureau API**: Mock API with predefined credit scores
- **Offer Mart Server**: Mock API with pre-approved limits

---

## 7. Implementation Roadmap

### Phase 1: Foundation (Week 1-2)
- [ ] Set up project structure
- [ ] Create mock CRM, Credit Bureau, and Offer Mart APIs
- [ ] Implement basic Master Agent orchestration
- [ ] Set up database schema
- [ ] Create 10+ dummy customer records

### Phase 2: Core Agents (Week 3-4)
- [ ] Implement Sales Agent
- [ ] Implement Verification Agent
- [ ] Implement Underwriting Agent
- [ ] Implement Sanction Letter Generator
- [ ] Integrate LLM for conversational AI

### Phase 3: Mobile App (Week 5-6)
- [ ] Design and implement chat UI
- [ ] Implement file upload functionality
- [ ] Create loan details display screen
- [ ] Integrate with backend APIs
- [ ] Add loading states and error handling

### Phase 4: Integration & Testing (Week 7)
- [ ] End-to-end integration testing
- [ ] Test all edge cases
- [ ] Performance optimization
- [ ] UI/UX refinements

### Phase 5: Documentation & Demo (Week 8)
- [ ] Create demo videos
- [ ] Prepare PPT presentation
- [ ] Document all features
- [ ] Final testing and bug fixes

---

## 8. Edge Cases & Error Handling

### 8.1 Edge Cases

1. **Customer Not Found in CRM**
   - Response: "I couldn't find your details. Let me collect your information."
   - Action: Collect KYC details manually

2. **Credit Score Not Available**
   - Response: "We're unable to fetch your credit score right now. Please try again later."
   - Action: Queue for retry or manual review

3. **Salary Slip Upload Fails**
   - Response: "The file upload failed. Please try again with a different format."
   - Action: Allow retry with format validation

4. **EMI Exceeds 50% of Salary**
   - Response: "Based on your salary, the EMI would exceed 50% of your income. We can offer a lower loan amount."
   - Action: Suggest alternative loan amount

5. **Network Connectivity Issues**
   - Response: "Connection lost. Please check your internet and try again."
   - Action: Retry mechanism with exponential backoff

6. **Invalid File Format**
   - Response: "Please upload a PDF or image file (JPG/PNG)."
   - Action: Validate file type before upload

7. **Session Timeout**
   - Response: "Your session has expired. Let's start fresh."
   - Action: Reset conversation state

### 8.2 Error Handling Strategy

- **User-Friendly Messages**: All errors shown in conversational tone
- **Retry Mechanisms**: Automatic retry for transient failures
- **Fallback Responses**: Default responses when agents fail
- **Logging**: Comprehensive logging for debugging
- **Monitoring**: Error tracking and alerting

---

## 9. PPT Slide Structure

### Slide 1: Problem Statement & Solution Overview
**Content:**
- Problem: Low sales success rate for personal loans
- Solution: AI-driven conversational loan sales assistant
- Key Benefits: Personalized experience, automated processing, 24/7 availability
- Architecture diagram (high-level)

### Slide 2: System Architecture & Agent Orchestration
**Content:**
- Detailed architecture diagram
- Master Agent role and responsibilities
- Worker Agents (Sales, Verification, Underwriting, Sanction Letter)
- Agent communication flow diagram
- State machine visualization

### Slide 3: User Journey & Workflow
**Content:**
- Complete user journey flowchart
- Three scenarios:
  1. Happy Path (Instant Approval)
  2. Salary Slip Required Path
  3. Rejection Path
- Key decision points and conditions

### Slide 4: Mobile Application UI/UX
**Content:**
- Chat interface wireframes
- Loan details screen
- File upload screen
- Approval/rejection screens
- Key UI features and interactions

### Slide 5: Technical Implementation & Demo
**Content:**
- Technical stack overview
- Key APIs and integrations
- Mock services architecture
- Demo highlights:
  - Conversational flow
  - Agent orchestration
  - Edge case handling
  - Sanction letter generation
- Next steps and future enhancements

---

## 10. Dummy Customer Data (10+ Customers)

### Customer 1: Rajesh Kumar
```json
{
  "customer_id": "CUST001",
  "name": "Rajesh Kumar",
  "age": 35,
  "city": "Mumbai",
  "phone": "+91-9876543210",
  "current_loans": [{"type": "home_loan", "outstanding": 2500000}],
  "credit_score": 780,
  "pre_approved_limit": 600000
}
```

### Customer 2: Priya Sharma
```json
{
  "customer_id": "CUST002",
  "name": "Priya Sharma",
  "age": 28,
  "city": "Delhi",
  "phone": "+91-9876543211",
  "current_loans": [],
  "credit_score": 720,
  "pre_approved_limit": 400000
}
```

### Customer 3: Amit Patel
```json
{
  "customer_id": "CUST003",
  "name": "Amit Patel",
  "age": 42,
  "city": "Ahmedabad",
  "phone": "+91-9876543212",
  "current_loans": [{"type": "auto_loan", "outstanding": 500000}],
  "credit_score": 650,
  "pre_approved_limit": 300000
}
```

### Customer 4: Sneha Reddy
```json
{
  "customer_id": "CUST004",
  "name": "Sneha Reddy",
  "age": 31,
  "city": "Bangalore",
  "phone": "+91-9876543213",
  "current_loans": [],
  "credit_score": 800,
  "pre_approved_limit": 800000
}
```

### Customer 5: Vikram Singh
```json
{
  "customer_id": "CUST005",
  "name": "Vikram Singh",
  "age": 38,
  "city": "Pune",
  "phone": "+91-9876543214",
  "current_loans": [{"type": "personal_loan", "outstanding": 200000}],
  "credit_score": 750,
  "pre_approved_limit": 500000
}
```

### Customer 6: Anjali Desai
```json
{
  "customer_id": "CUST006",
  "name": "Anjali Desai",
  "age": 29,
  "city": "Surat",
  "phone": "+91-9876543215",
  "current_loans": [],
  "credit_score": 680,
  "pre_approved_limit": 250000
}
```

### Customer 7: Rohan Mehta
```json
{
  "customer_id": "CUST007",
  "name": "Rohan Mehta",
  "age": 33,
  "city": "Mumbai",
  "phone": "+91-9876543216",
  "current_loans": [{"type": "home_loan", "outstanding": 3000000}],
  "credit_score": 790,
  "pre_approved_limit": 700000
}
```

### Customer 8: Kavita Nair
```json
{
  "customer_id": "CUST008",
  "name": "Kavita Nair",
  "age": 27,
  "city": "Chennai",
  "phone": "+91-9876543217",
  "current_loans": [],
  "credit_score": 710,
  "pre_approved_limit": 350000
}
```

### Customer 9: Manoj Joshi
```json
{
  "customer_id": "CUST009",
  "name": "Manoj Joshi",
  "age": 45,
  "city": "Jaipur",
  "phone": "+91-9876543218",
  "current_loans": [{"type": "auto_loan", "outstanding": 300000}],
  "credit_score": 620,
  "pre_approved_limit": 200000
}
```

### Customer 10: Divya Agarwal
```json
{
  "customer_id": "CUST010",
  "name": "Divya Agarwal",
  "age": 30,
  "city": "Hyderabad",
  "phone": "+91-9876543219",
  "current_loans": [],
  "credit_score": 760,
  "pre_approved_limit": 550000
}
```

### Customer 11: Sameer Khan
```json
{
  "customer_id": "CUST011",
  "name": "Sameer Khan",
  "age": 36,
  "city": "Lucknow",
  "phone": "+91-9876543220",
  "current_loans": [{"type": "personal_loan", "outstanding": 150000}],
  "credit_score": 740,
  "pre_approved_limit": 450000
}
```

### Customer 12: Meera Iyer
```json
{
  "customer_id": "CUST012",
  "name": "Meera Iyer",
  "age": 32,
  "city": "Bangalore",
  "phone": "+91-9876543221",
  "current_loans": [],
  "credit_score": 820,
  "pre_approved_limit": 900000
}
```

---

## 11. Conversation Examples

### Example 1: Successful Instant Approval

```
🤖 Master Agent: Hi! I'm your personal loan assistant from Tata Capital. How can I help you today?

👤 Customer: I need a personal loan of ₹5 lakhs

🤖 Master Agent: Great! Let me help you with that. What's your name?

👤 Customer: My name is Rajesh Kumar

🤖 Master Agent: Perfect, Rajesh! I can offer you a personal loan of ₹5,00,000 at an interest rate of 12.5% per annum for 36 months. Your EMI would be ₹16,750 per month. Does this work for you?

👤 Customer: Yes, that sounds good

🤖 Master Agent: Excellent! Let me verify your details and process your application.

[Verification in progress...]

🤖 Master Agent: Your details have been verified. I'm now checking your credit eligibility.

[Underwriting in progress...]

🤖 Master Agent: Great news, Rajesh! Your loan has been approved instantly. Your credit score is 780 and you have a pre-approved limit of ₹6,00,000. I'm generating your sanction letter now.

[Sanction letter generation...]

🤖 Master Agent: Your sanction letter is ready! You can download it from the app. Your loan will be disbursed within 24-48 hours. Is there anything else I can help you with?

👤 Customer: No, thank you!

🤖 Master Agent: You're welcome! Have a great day!
```

### Example 2: Salary Slip Required

```
🤖 Master Agent: Hi! I'm your personal loan assistant from Tata Capital. How can I help you today?

👤 Customer: I want to apply for a ₹5 lakh personal loan

🤖 Master Agent: I'd be happy to help! May I know your name?

👤 Customer: Priya Sharma

🤖 Master Agent: Thank you, Priya! I can offer you ₹5,00,000 at 12.5% interest for 36 months. The EMI would be ₹16,750. Interested?

👤 Customer: Yes, please proceed

🤖 Master Agent: Perfect! Verifying your details...

[Verification completed]

🤖 Master Agent: Your details are verified. Checking your eligibility now...

[Underwriting in progress...]

🤖 Master Agent: Priya, I need your latest salary slip to complete the approval. Your requested amount is slightly above your pre-approved limit. Please upload your salary slip (PDF or image).

👤 Customer: [Uploads salary slip]

🤖 Master Agent: Thank you! I'm reviewing your salary slip...

[Salary verification...]

🤖 Master Agent: Excellent news! Your loan is approved. Your EMI of ₹16,750 is 41.8% of your monthly salary, which is within our limits. Generating your sanction letter...

[Sanction letter generated]

🤖 Master Agent: Your sanction letter is ready for download. The loan will be disbursed soon. Thank you for choosing Tata Capital!
```

### Example 3: Rejection Scenario

```
🤖 Master Agent: Hi! I'm your personal loan assistant. How can I help you?

👤 Customer: I need ₹5 lakhs personal loan

🤖 Master Agent: Sure! What's your name?

👤 Customer: Amit Patel

🤖 Master Agent: Thanks, Amit! I can offer ₹5,00,000 at 13% interest for 36 months. EMI would be ₹16,900. Shall we proceed?

👤 Customer: Yes

🤖 Master Agent: Verifying your information...

[Verification completed]

🤖 Master Agent: Checking your credit eligibility...

[Underwriting in progress...]

🤖 Master Agent: I'm sorry, Amit, but we're unable to approve your loan application at this time. Your credit score is 650, which is below our minimum requirement of 700. However, I'd be happy to help you improve your credit score and reapply in the future. Would you like some tips on improving your credit score?

👤 Customer: Yes, please

🤖 Master Agent: Here are some ways to improve your credit score:
1. Pay all existing loans and credit card bills on time
2. Keep your credit utilization below 30%
3. Avoid applying for multiple loans simultaneously
4. Maintain a good mix of credit types

Feel free to reach out once your credit score improves. Have a great day!
```

---

## 12. Key Metrics & Success Criteria

### 12.1 Success Metrics
- **Conversation Completion Rate**: % of conversations that reach sanction letter
- **Approval Rate**: % of applications approved
- **Average Processing Time**: Time from start to sanction letter
- **User Satisfaction**: Based on conversation quality
- **Agent Efficiency**: Number of successful handoffs between agents

### 12.2 Technical Metrics
- **API Response Time**: < 2 seconds for agent responses
- **File Upload Success Rate**: > 95%
- **System Uptime**: > 99%
- **Error Rate**: < 1%

---

## 13. Security & Compliance Considerations

### 13.1 Data Security
- **Encryption**: All data encrypted in transit (HTTPS) and at rest
- **Authentication**: Customer authentication via OTP or biometric
- **PII Protection**: Sensitive data masked in logs
- **File Storage**: Secure storage for salary slips with access controls

### 13.2 Compliance
- **KYC Compliance**: Verification as per RBI guidelines
- **Data Privacy**: GDPR/Indian data protection compliance
- **Audit Trail**: Complete logging of all agent actions
- **Consent Management**: Customer consent for data processing

---

## 14. Future Enhancements

1. **Multi-language Support**: Hindi, Tamil, Telugu, etc.
2. **Voice Interface**: Voice-based conversations
3. **Video KYC**: Video call integration for verification
4. **Real-time Notifications**: Push notifications for status updates
5. **Loan Calculator**: Interactive EMI calculator
6. **Document Management**: Upload and manage multiple documents
7. **Loan Tracking**: Track loan disbursement and repayment
8. **Referral Program**: Refer friends and earn rewards
9. **AI-powered Recommendations**: Suggest optimal loan terms
10. **Integration with Banking Apps**: Direct integration with UPI/banking

---

## 15. Team Roles & Responsibilities

### Development Team
- **Backend Developer**: Master Agent, Worker Agents, APIs
- **Mobile Developer**: React Native/Flutter app development
- **AI/ML Engineer**: LLM integration, agent orchestration
- **DevOps Engineer**: Infrastructure, deployment, monitoring

### Design Team
- **UI/UX Designer**: Wireframes, mockups, user experience
- **Visual Designer**: Branding, icons, illustrations

### Testing Team
- **QA Engineer**: End-to-end testing, edge case validation
- **Test Automation**: Automated test suites

### Product Team
- **Product Manager**: Requirements, prioritization, roadmap
- **Business Analyst**: Business logic, compliance requirements

---

## Appendix A: Glossary

- **NBFC**: Non-Banking Financial Company
- **KYC**: Know Your Customer
- **EMI**: Equated Monthly Installment
- **Credit Score**: Numerical representation of creditworthiness (0-900)
- **Pre-approved Limit**: Maximum loan amount approved without additional verification
- **Sanction Letter**: Official document approving the loan
- **Underwriting**: Process of evaluating loan eligibility
- **Orchestration**: Coordination of multiple agents to complete a workflow

---

## Appendix B: References

- RBI Guidelines for NBFCs
- Personal Loan Industry Standards
- Conversational AI Best Practices
- Agent-based System Design Patterns

---

**Document Version**: 1.0  
**Last Updated**: March 2024  
**Prepared For**: BFSI Tata Capital Challenge - MVP Development

