# Database Schema
## BFSI Tata Capital - Personal Loan Sales Assistant

---

## Database: PostgreSQL

---

## Tables

### 1. customers

Stores customer information and KYC details.

```sql
CREATE TABLE customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    age INTEGER NOT NULL,
    phone VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(255),
    address_street VARCHAR(255),
    address_city VARCHAR(100),
    address_state VARCHAR(100),
    address_pincode VARCHAR(10),
    kyc_status VARCHAR(20) DEFAULT 'pending',
    kyc_verified_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customers_phone ON customers(phone);
CREATE INDEX idx_customers_kyc_status ON customers(kyc_status);
```

**Sample Data**:
```sql
INSERT INTO customers VALUES
('CUST001', 'Rajesh Kumar', 35, '+91-9876543210', 'rajesh.kumar@email.com', 
 '123 Main Street', 'Mumbai', 'Maharashtra', '400001', 'verified', '2024-01-15 10:00:00', 
 CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
```

---

### 2. customer_loans

Stores current loans for each customer.

```sql
CREATE TABLE customer_loans (
    loan_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50) NOT NULL REFERENCES customers(customer_id),
    loan_type VARCHAR(50) NOT NULL,
    outstanding_amount DECIMAL(15, 2) NOT NULL,
    emi DECIMAL(10, 2) NOT NULL,
    tenure_remaining_months INTEGER,
    disbursed_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customer_loans_customer_id ON customer_loans(customer_id);
```

**Sample Data**:
```sql
INSERT INTO customer_loans VALUES
('LOAN001', 'CUST001', 'home_loan', 2500000.00, 25000.00, 120, '2020-01-15', 
 CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
```

---

### 3. credit_scores

Stores credit score information.

```sql
CREATE TABLE credit_scores (
    customer_id VARCHAR(50) PRIMARY KEY REFERENCES customers(customer_id),
    credit_score INTEGER NOT NULL CHECK (credit_score >= 0 AND credit_score <= 900),
    score_category VARCHAR(20),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_loans INTEGER DEFAULT 0,
    active_loans INTEGER DEFAULT 0,
    defaults INTEGER DEFAULT 0,
    payment_history VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_credit_scores_score ON credit_scores(credit_score);
```

**Sample Data**:
```sql
INSERT INTO credit_scores VALUES
('CUST001', 780, 'excellent', CURRENT_TIMESTAMP, 2, 1, 0, 'excellent', 
 CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
```

---

### 4. pre_approved_limits

Stores pre-approved loan limits for customers.

```sql
CREATE TABLE pre_approved_limits (
    customer_id VARCHAR(50) PRIMARY KEY REFERENCES customers(customer_id),
    pre_approved_limit DECIMAL(15, 2) NOT NULL,
    interest_rate_min DECIMAL(5, 2),
    interest_rate_max DECIMAL(5, 2),
    interest_rate_recommended DECIMAL(5, 2),
    valid_until DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_pre_approved_limits_valid_until ON pre_approved_limits(valid_until);
```

**Sample Data**:
```sql
INSERT INTO pre_approved_limits VALUES
('CUST001', 600000.00, 11.50, 13.50, 12.50, '2024-12-31', 
 CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
```

---

### 5. chat_sessions

Stores chat session information.

```sql
CREATE TABLE chat_sessions (
    session_id VARCHAR(100) PRIMARY KEY,
    customer_id VARCHAR(50) NOT NULL REFERENCES customers(customer_id),
    current_state VARCHAR(50) NOT NULL,
    active_agent VARCHAR(50),
    application_id VARCHAR(50),
    started_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_activity_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ended_at TIMESTAMP,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE INDEX idx_chat_sessions_customer_id ON chat_sessions(customer_id);
CREATE INDEX idx_chat_sessions_status ON chat_sessions(status);
```

---

### 6. chat_messages

Stores individual chat messages.

```sql
CREATE TABLE chat_messages (
    message_id VARCHAR(100) PRIMARY KEY,
    session_id VARCHAR(100) NOT NULL REFERENCES chat_sessions(session_id),
    sender VARCHAR(20) NOT NULL CHECK (sender IN ('customer', 'agent')),
    message_text TEXT NOT NULL,
    agent_type VARCHAR(50),
    metadata JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_chat_messages_session_id ON chat_messages(session_id);
CREATE INDEX idx_chat_messages_created_at ON chat_messages(created_at);
```

---

### 7. loan_applications

Stores loan application details.

```sql
CREATE TABLE loan_applications (
    application_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50) NOT NULL REFERENCES customers(customer_id),
    session_id VARCHAR(100) REFERENCES chat_sessions(session_id),
    requested_amount DECIMAL(15, 2) NOT NULL,
    approved_amount DECIMAL(15, 2),
    tenure_months INTEGER NOT NULL,
    interest_rate DECIMAL(5, 2) NOT NULL,
    emi DECIMAL(10, 2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'pending',
    approval_type VARCHAR(20),
    rejection_reason TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    approved_at TIMESTAMP,
    rejected_at TIMESTAMP
);

CREATE INDEX idx_loan_applications_customer_id ON loan_applications(customer_id);
CREATE INDEX idx_loan_applications_status ON loan_applications(status);
```

---

### 8. application_workflow_steps

Tracks workflow steps for each application.

```sql
CREATE TABLE application_workflow_steps (
    step_id VARCHAR(100) PRIMARY KEY,
    application_id VARCHAR(50) NOT NULL REFERENCES loan_applications(application_id),
    step_name VARCHAR(50) NOT NULL,
    agent_type VARCHAR(50),
    status VARCHAR(20) NOT NULL DEFAULT 'pending',
    started_at TIMESTAMP,
    completed_at TIMESTAMP,
    error_message TEXT,
    metadata JSONB
);

CREATE INDEX idx_workflow_steps_application_id ON application_workflow_steps(application_id);
CREATE INDEX idx_workflow_steps_status ON application_workflow_steps(status);
```

---

### 9. file_uploads

Stores information about uploaded files (salary slips).

```sql
CREATE TABLE file_uploads (
    upload_id VARCHAR(100) PRIMARY KEY,
    customer_id VARCHAR(50) NOT NULL REFERENCES customers(customer_id),
    application_id VARCHAR(50) REFERENCES loan_applications(application_id),
    file_type VARCHAR(20) NOT NULL,
    file_name VARCHAR(255) NOT NULL,
    file_url TEXT NOT NULL,
    file_size_bytes BIGINT,
    extracted_salary DECIMAL(10, 2),
    extraction_status VARCHAR(20) DEFAULT 'pending',
    verification_status VARCHAR(20) DEFAULT 'pending',
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    verified_at TIMESTAMP
);

CREATE INDEX idx_file_uploads_customer_id ON file_uploads(customer_id);
CREATE INDEX idx_file_uploads_application_id ON file_uploads(application_id);
```

---

### 10. sanction_letters

Stores sanction letter information.

```sql
CREATE TABLE sanction_letters (
    sanction_letter_id VARCHAR(100) PRIMARY KEY,
    application_id VARCHAR(50) NOT NULL UNIQUE REFERENCES loan_applications(application_id),
    customer_id VARCHAR(50) NOT NULL REFERENCES customers(customer_id),
    sanction_letter_url TEXT NOT NULL,
    file_size_bytes BIGINT,
    generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    download_expires_at TIMESTAMP,
    download_count INTEGER DEFAULT 0
);

CREATE INDEX idx_sanction_letters_application_id ON sanction_letters(application_id);
CREATE INDEX idx_sanction_letters_customer_id ON sanction_letters(customer_id);
```

---

## Views

### 1. customer_summary_view

Provides a comprehensive view of customer information.

```sql
CREATE VIEW customer_summary_view AS
SELECT 
    c.customer_id,
    c.name,
    c.age,
    c.phone,
    c.kyc_status,
    cs.credit_score,
    cs.score_category,
    pal.pre_approved_limit,
    COUNT(cl.loan_id) as total_loans,
    SUM(cl.outstanding_amount) as total_outstanding
FROM customers c
LEFT JOIN credit_scores cs ON c.customer_id = cs.customer_id
LEFT JOIN pre_approved_limits pal ON c.customer_id = pal.customer_id
LEFT JOIN customer_loans cl ON c.customer_id = cl.customer_id
GROUP BY c.customer_id, cs.credit_score, cs.score_category, pal.pre_approved_limit;
```

---

### 2. application_status_view

Provides application status with workflow progress.

```sql
CREATE VIEW application_status_view AS
SELECT 
    la.application_id,
    la.customer_id,
    la.requested_amount,
    la.status,
    la.approval_type,
    COUNT(aws.step_id) as total_steps,
    COUNT(CASE WHEN aws.status = 'completed' THEN 1 END) as completed_steps,
    MAX(aws.completed_at) as last_step_completed_at
FROM loan_applications la
LEFT JOIN application_workflow_steps aws ON la.application_id = aws.application_id
GROUP BY la.application_id, la.customer_id, la.requested_amount, la.status, la.approval_type;
```

---

## Stored Procedures

### 1. calculate_emi

Calculates EMI for given loan parameters.

```sql
CREATE OR REPLACE FUNCTION calculate_emi(
    p_loan_amount DECIMAL,
    p_interest_rate DECIMAL,
    p_tenure_months INTEGER
) RETURNS DECIMAL AS $$
DECLARE
    v_monthly_rate DECIMAL;
    v_emi DECIMAL;
BEGIN
    v_monthly_rate := p_interest_rate / 12 / 100;
    v_emi := p_loan_amount * v_monthly_rate * 
             POWER(1 + v_monthly_rate, p_tenure_months) / 
             (POWER(1 + v_monthly_rate, p_tenure_months) - 1);
    RETURN ROUND(v_emi, 2);
END;
$$ LANGUAGE plpgsql;
```

---

### 2. check_loan_eligibility

Checks if customer is eligible for the requested loan amount.

```sql
CREATE OR REPLACE FUNCTION check_loan_eligibility(
    p_customer_id VARCHAR,
    p_requested_amount DECIMAL
) RETURNS JSONB AS $$
DECLARE
    v_credit_score INTEGER;
    v_pre_approved_limit DECIMAL;
    v_result JSONB;
BEGIN
    SELECT credit_score INTO v_credit_score
    FROM credit_scores
    WHERE customer_id = p_customer_id;
    
    SELECT pre_approved_limit INTO v_pre_approved_limit
    FROM pre_approved_limits
    WHERE customer_id = p_customer_id;
    
    IF v_credit_score < 700 THEN
        v_result := jsonb_build_object(
            'eligible', false,
            'reason', 'credit_score_below_minimum',
            'credit_score', v_credit_score
        );
    ELSIF p_requested_amount <= v_pre_approved_limit THEN
        v_result := jsonb_build_object(
            'eligible', true,
            'approval_type', 'instant',
            'credit_score', v_credit_score,
            'pre_approved_limit', v_pre_approved_limit
        );
    ELSIF p_requested_amount <= v_pre_approved_limit * 2 THEN
        v_result := jsonb_build_object(
            'eligible', true,
            'approval_type', 'salary_slip_required',
            'credit_score', v_credit_score,
            'pre_approved_limit', v_pre_approved_limit
        );
    ELSE
        v_result := jsonb_build_object(
            'eligible', false,
            'reason', 'amount_exceeds_limit',
            'requested_amount', p_requested_amount,
            'max_allowed', v_pre_approved_limit * 2
        );
    END IF;
    
    RETURN v_result;
END;
$$ LANGUAGE plpgsql;
```

---

## Triggers

### 1. update_timestamp_trigger

Automatically updates the `updated_at` timestamp.

```sql
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_customers_timestamp
    BEFORE UPDATE ON customers
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_loan_applications_timestamp
    BEFORE UPDATE ON loan_applications
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();
```

---

## Sample Queries

### Get customer with all details
```sql
SELECT * FROM customer_summary_view WHERE customer_id = 'CUST001';
```

### Get active applications
```sql
SELECT * FROM application_status_view WHERE status = 'pending';
```

### Get chat history
```sql
SELECT * FROM chat_messages 
WHERE session_id = 'SESSION123' 
ORDER BY created_at ASC;
```

### Get application workflow progress
```sql
SELECT step_name, status, started_at, completed_at
FROM application_workflow_steps
WHERE application_id = 'APP001'
ORDER BY started_at ASC;
```

---

## Data Seeding Script

See `seed_data.sql` for complete seeding script with 12+ customers.

---

**Document Version**: 1.0  
**Last Updated**: March 2024

