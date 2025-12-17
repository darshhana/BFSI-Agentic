# API Specifications
## BFSI Tata Capital - Personal Loan Sales Assistant

---

## Base URL
```
Production: https://api.tatacapital-loans.com/v1
Development: http://localhost:3000/api/v1
```

---

## Authentication
All APIs require authentication token in header:
```
Authorization: Bearer <token>
```

---

## 1. Chat/Master Agent APIs

### 1.1 Send Message
**Endpoint**: `POST /chat/message`

**Request Body**:
```json
{
  "customer_id": "CUST001",
  "message": "I need a personal loan",
  "session_id": "SESSION123" // Optional, generated if not provided
}
```

**Response**:
```json
{
  "success": true,
  "session_id": "SESSION123",
  "response": "Great! Let me help you with that. What's your name?",
  "agent_status": {
    "current_agent": "sales_agent",
    "state": "collecting_customer_name",
    "workflow_step": "sales_negotiation"
  },
  "metadata": {
    "timestamp": "2024-03-20T10:00:00Z",
    "response_time_ms": 1200
  }
}
```

**Error Response**:
```json
{
  "success": false,
  "error": {
    "code": "INVALID_CUSTOMER",
    "message": "Customer not found",
    "details": {}
  }
}
```

---

### 1.2 Get Chat Status
**Endpoint**: `GET /chat/status/{session_id}`

**Response**:
```json
{
  "success": true,
  "session_id": "SESSION123",
  "current_state": "underwriting_in_progress",
  "active_agent": "underwriting_agent",
  "progress": 75,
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
      "status": "in_progress",
      "timestamp": "2024-03-20T10:10:00Z"
    }
  ]
}
```

---

### 1.3 Get Conversation History
**Endpoint**: `GET /chat/history/{session_id}`

**Query Parameters**:
- `limit`: Number of messages (default: 50)
- `offset`: Pagination offset (default: 0)

**Response**:
```json
{
  "success": true,
  "session_id": "SESSION123",
  "messages": [
    {
      "id": "MSG001",
      "sender": "customer",
      "message": "I need a personal loan",
      "timestamp": "2024-03-20T10:00:00Z"
    },
    {
      "id": "MSG002",
      "sender": "agent",
      "message": "Great! Let me help you with that.",
      "timestamp": "2024-03-20T10:00:01Z",
      "agent_type": "master_agent"
    }
  ],
  "total": 10,
  "has_more": false
}
```

---

## 2. CRM Server APIs (Mock)

### 2.1 Get Customer Details
**Endpoint**: `GET /crm/customer/{customer_id}`

**Response**:
```json
{
  "success": true,
  "customer": {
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
    "kyc_status": "verified",
    "kyc_verified_date": "2024-01-15",
    "current_loans": [
      {
        "loan_id": "LOAN001",
        "type": "home_loan",
        "outstanding_amount": 2500000,
        "emi": 25000,
        "tenure_remaining_months": 120
      }
    ]
  }
}
```

---

### 2.2 Verify KYC Details
**Endpoint**: `POST /crm/verify-kyc`

**Request Body**:
```json
{
  "customer_id": "CUST001",
  "phone": "+91-9876543210",
  "address": {
    "street": "123 Main Street",
    "city": "Mumbai",
    "state": "Maharashtra",
    "pincode": "400001"
  }
}
```

**Response**:
```json
{
  "success": true,
  "verification": {
    "phone_verified": true,
    "address_verified": true,
    "overall_status": "verified",
    "verification_timestamp": "2024-03-20T10:05:00Z"
  }
}
```

---

## 3. Credit Bureau API (Mock)

### 3.1 Get Credit Score
**Endpoint**: `GET /credit-bureau/score/{customer_id}`

**Response**:
```json
{
  "success": true,
  "credit_report": {
    "customer_id": "CUST001",
    "credit_score": 780,
    "score_range": "700-900",
    "score_category": "excellent",
    "last_updated": "2024-03-15T00:00:00Z",
    "credit_history": {
      "total_loans": 2,
      "active_loans": 1,
      "closed_loans": 1,
      "defaults": 0,
      "payment_history": "excellent",
      "average_payment_delay_days": 0
    },
    "credit_utilization": {
      "current_utilization": 35.5,
      "recommended_max": 30
    }
  }
}
```

---

### 3.2 Get Credit History
**Endpoint**: `GET /credit-bureau/history/{customer_id}`

**Response**:
```json
{
  "success": true,
  "history": [
    {
      "loan_id": "LOAN001",
      "type": "home_loan",
      "status": "active",
      "disbursed_date": "2020-01-15",
      "amount": 5000000,
      "outstanding": 2500000,
      "payment_status": "on_time"
    }
  ]
}
```

---

## 4. Offer Mart API (Mock)

### 4.1 Get Pre-approved Offers
**Endpoint**: `GET /offers/pre-approved/{customer_id}`

**Response**:
```json
{
  "success": true,
  "offers": {
    "customer_id": "CUST001",
    "pre_approved_limit": 600000,
    "interest_rate_range": {
      "min": 11.5,
      "max": 13.5,
      "recommended": 12.5
    },
    "tenure_options": [12, 24, 36, 48, 60],
    "valid_until": "2024-12-31",
    "offer_type": "pre_approved",
    "eligibility_criteria": {
      "min_credit_score": 700,
      "min_age": 21,
      "max_age": 65
    }
  }
}
```

---

### 4.2 Calculate EMI
**Endpoint**: `POST /offers/calculate-emi`

**Request Body**:
```json
{
  "loan_amount": 500000,
  "interest_rate": 12.5,
  "tenure_months": 36
}
```

**Response**:
```json
{
  "success": true,
  "emi_details": {
    "loan_amount": 500000,
    "interest_rate": 12.5,
    "tenure_months": 36,
    "emi": 16750,
    "total_interest": 103000,
    "total_amount": 603000,
    "breakdown": {
      "principal": 500000,
      "interest": 103000
    }
  }
}
```

---

## 5. File Upload APIs

### 5.1 Upload Salary Slip
**Endpoint**: `POST /upload/salary-slip`

**Content-Type**: `multipart/form-data`

**Form Data**:
- `customer_id`: string (required)
- `application_id`: string (required)
- `file`: file (required, PDF or image)

**Response**:
```json
{
  "success": true,
  "upload": {
    "upload_id": "UPLOAD001",
    "file_url": "https://storage.example.com/salary-slips/UPLOAD001.pdf",
    "file_name": "salary_slip_march_2024.pdf",
    "file_size_bytes": 245760,
    "file_type": "application/pdf",
    "extracted_data": {
      "salary": 40000,
      "extraction_status": "success",
      "extracted_at": "2024-03-20T10:12:00Z"
    },
    "verification_status": "pending",
    "uploaded_at": "2024-03-20T10:12:00Z"
  }
}
```

---

### 5.2 Get Upload Status
**Endpoint**: `GET /upload/status/{upload_id}`

**Response**:
```json
{
  "success": true,
  "upload_id": "UPLOAD001",
  "verification_status": "verified",
  "extracted_salary": 40000,
  "verified_at": "2024-03-20T10:13:00Z"
}
```

---

## 6. Loan Application APIs

### 6.1 Create Loan Application
**Endpoint**: `POST /applications/create`

**Request Body**:
```json
{
  "customer_id": "CUST001",
  "requested_amount": 500000,
  "tenure_months": 36,
  "interest_rate": 12.5,
  "purpose": "personal_expense"
}
```

**Response**:
```json
{
  "success": true,
  "application": {
    "application_id": "APP001",
    "customer_id": "CUST001",
    "requested_amount": 500000,
    "tenure_months": 36,
    "interest_rate": 12.5,
    "emi": 16750,
    "status": "pending",
    "created_at": "2024-03-20T10:00:00Z"
  }
}
```

---

### 6.2 Get Application Status
**Endpoint**: `GET /applications/{application_id}`

**Response**:
```json
{
  "success": true,
  "application": {
    "application_id": "APP001",
    "customer_id": "CUST001",
    "requested_amount": 500000,
    "tenure_months": 36,
    "interest_rate": 12.5,
    "emi": 16750,
    "status": "approved",
    "approval_date": "2024-03-20T10:15:00Z",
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
        "timestamp": "2024-03-20T10:10:00Z",
        "details": {
          "credit_score": 780,
          "pre_approved_limit": 600000,
          "approval_type": "instant"
        }
      },
      {
        "step": "sanction_letter",
        "status": "completed",
        "timestamp": "2024-03-20T10:15:00Z"
      }
    ],
    "sanction_letter_url": "https://storage.example.com/sanction-letters/APP001.pdf"
  }
}
```

---

## 7. Sanction Letter APIs

### 7.1 Generate Sanction Letter
**Endpoint**: `POST /sanction-letter/generate`

**Request Body**:
```json
{
  "application_id": "APP001",
  "customer_id": "CUST001"
}
```

**Response**:
```json
{
  "success": true,
  "sanction_letter": {
    "application_id": "APP001",
    "sanction_letter_id": "SL001",
    "sanction_letter_url": "https://storage.example.com/sanction-letters/APP001.pdf",
    "generated_at": "2024-03-20T10:15:00Z",
    "download_expires_at": "2024-04-20T10:15:00Z",
    "file_size_bytes": 156789
  }
}
```

---

### 7.2 Download Sanction Letter
**Endpoint**: `GET /sanction-letter/{application_id}/download`

**Response**: PDF file download

**Headers**:
```
Content-Type: application/pdf
Content-Disposition: attachment; filename="sanction_letter_APP001.pdf"
```

---

## 8. Error Codes

### Common Error Codes

| Code | Message | Description |
|------|---------|-------------|
| `INVALID_CUSTOMER` | Customer not found | Customer ID doesn't exist |
| `INVALID_SESSION` | Session not found | Session ID is invalid or expired |
| `VERIFICATION_FAILED` | KYC verification failed | Phone or address mismatch |
| `CREDIT_SCORE_UNAVAILABLE` | Credit score not available | Unable to fetch credit score |
| `INSUFFICIENT_CREDIT` | Credit score too low | Credit score below 700 |
| `LOAN_AMOUNT_EXCEEDED` | Loan amount exceeds limit | Requested amount > 2× pre-approved |
| `FILE_UPLOAD_FAILED` | File upload failed | Upload error or invalid format |
| `SALARY_INSUFFICIENT` | EMI exceeds salary limit | EMI > 50% of salary |
| `APPLICATION_REJECTED` | Application rejected | Loan application rejected |
| `SERVER_ERROR` | Internal server error | Unexpected server error |

### Error Response Format
```json
{
  "success": false,
  "error": {
    "code": "INVALID_CUSTOMER",
    "message": "Customer not found",
    "details": {
      "customer_id": "CUST999",
      "suggestion": "Please verify your customer ID"
    },
    "timestamp": "2024-03-20T10:00:00Z"
  }
}
```

---

## 9. Rate Limiting

- **Chat API**: 60 requests per minute per customer
- **File Upload**: 5 uploads per hour per customer
- **Application APIs**: 10 requests per minute per customer

**Rate Limit Headers**:
```
X-RateLimit-Limit: 60
X-RateLimit-Remaining: 45
X-RateLimit-Reset: 1647849600
```

---

## 10. Webhooks (Optional)

### 10.1 Application Status Webhook
**Endpoint**: `POST /webhooks/application-status`

**Payload**:
```json
{
  "event": "application.approved",
  "application_id": "APP001",
  "customer_id": "CUST001",
  "status": "approved",
  "timestamp": "2024-03-20T10:15:00Z"
}
```

---

## 11. Testing Endpoints

### 11.1 Health Check
**Endpoint**: `GET /health`

**Response**:
```json
{
  "status": "healthy",
  "timestamp": "2024-03-20T10:00:00Z",
  "services": {
    "database": "connected",
    "crm_server": "connected",
    "credit_bureau": "connected",
    "offer_mart": "connected"
  }
}
```

---

## 12. API Versioning

All APIs are versioned in the URL path:
- Current version: `v1`
- Future versions: `v2`, `v3`, etc.

---

**Document Version**: 1.0  
**Last Updated**: March 2024

