# Presentation Architecture Diagram

## Best Architecture for Slide Presentation

```mermaid
graph TB
    subgraph "Client Layer"
        CLIENT[📱 Flutter Mobile App<br/>Cross-platform iOS & Android]
    end

    subgraph "GCP Cloud Platform"
        subgraph "API Gateway"
            GATEWAY[🌐 API Gateway<br/>Cloud Run<br/>Authentication • Rate Limiting • Routing]
        end

        subgraph "Orchestration Layer"
            MASTER[🎯 Master Agent<br/>Cloud Run<br/>Workflow Orchestration • State Management]
        end

        subgraph "Specialized Agents"
            SALES[💼 Sales Agent<br/>Loan Negotiation • EMI Calculation]
            VERIFY[✅ Verification Agent<br/>KYC Validation • Customer Check]
            UNDERWRITE[📊 Underwriting Agent<br/>Credit Evaluation • Approval Decision]
        end

        subgraph "Business Services"
            OFFER[💰 Offer Mart API<br/>Pre-approved Limits • Interest Rates]
            CRM[👤 CRM Service<br/>Customer Data • KYC Status]
            CREDIT[📈 Credit Bureau API<br/>Credit Scores • History]
            DOC[📄 Document Generator<br/>Sanction Letters • PDF Creation]
        end

        subgraph "AI & Intelligence"
            AI[🤖 Vertex AI Gemini<br/>Natural Language Processing<br/>Conversational AI]
        end

        subgraph "Data & Storage"
            SQL[(💾 Cloud SQL<br/>PostgreSQL<br/>Sessions • Messages • Applications)]
            STORAGE[(📦 Cloud Storage<br/>PDFs • Documents • Files)]
            CACHE[(⚡ Redis<br/>Cache • Rate Limiting • Sessions)]
        end
    end

    %% Main Flow
    CLIENT -->|HTTPS REST API| GATEWAY
    GATEWAY -->|Routes & Validates| MASTER
    GATEWAY -.->|Rate Limit| CACHE

    %% Orchestration
    MASTER -->|Orchestrates| SALES
    MASTER -->|Orchestrates| VERIFY
    MASTER -->|Orchestrates| UNDERWRITE
    MASTER -->|Triggers| DOC
    MASTER -->|Reads/Writes| SQL
    MASTER -.->|Caches| CACHE

    %% Agent to Service Connections
    SALES -->|Fetches Offers| OFFER
    SALES -.->|AI Processing| AI
    VERIFY -->|Customer Data| CRM
    VERIFY -.->|AI Processing| AI
    UNDERWRITE -->|Credit Score| CREDIT
    UNDERWRITE -->|Pre-approved| OFFER
    UNDERWRITE -->|Reads/Writes| SQL

    %% Service to Data
    OFFER -->|Queries| SQL
    CRM -->|Queries| SQL
    CREDIT -->|Queries| SQL
    DOC -->|Reads Data| SQL
    DOC -->|Uploads PDF| STORAGE

    %% AI Integration
    MASTER -.->|AI Responses| AI

    %% Client to Storage
    CLIENT -->|Downloads| STORAGE

    %% Styling
    style CLIENT fill:#4A90E2,stroke:#2E5C8A,stroke-width:3px,color:#fff
    style GATEWAY fill:#50C878,stroke:#2E7D4E,stroke-width:2px,color:#fff
    style MASTER fill:#FF6B6B,stroke:#C92A2A,stroke-width:3px,color:#fff
    style SALES fill:#FFA500,stroke:#CC7700,stroke-width:2px,color:#fff
    style VERIFY fill:#9B59B6,stroke:#6C3483,stroke-width:2px,color:#fff
    style UNDERWRITE fill:#E74C3C,stroke:#A93226,stroke-width:2px,color:#fff
    style AI fill:#3498DB,stroke:#21618C,stroke-width:3px,color:#fff
    style SQL fill:#34495E,stroke:#1B2631,stroke-width:2px,color:#fff
    style STORAGE fill:#16A085,stroke:#0E6655,stroke-width:2px,color:#fff
    style CACHE fill:#E67E22,stroke:#A04000,stroke-width:2px,color:#fff
```

## Alternative: Cleaner Presentation Version (Simplified)

```mermaid
graph TB
    subgraph "Frontend"
        APP[📱 Flutter Mobile App]
    end

    subgraph "GCP Cloud Architecture"
        API[🌐 API Gateway<br/>Cloud Run]
        ORCH[🎯 Master Agent<br/>Orchestrator]
        
        subgraph "Agent Layer"
            A1[💼 Sales]
            A2[✅ Verify]
            A3[📊 Underwrite]
        end
        
        subgraph "Services"
            S1[💰 Offers]
            S2[👤 CRM]
            S3[📈 Credit]
            S4[📄 Documents]
        end
        
        AI[🤖 Vertex AI Gemini]
        
        subgraph "Data"
            DB[(💾 PostgreSQL)]
            STORE[(📦 Storage)]
            REDIS[(⚡ Redis)]
        end
    end

    APP --> API
    API --> ORCH
    ORCH --> A1 & A2 & A3 & S4
    A1 --> S1 & AI
    A2 --> S2 & AI
    A3 --> S3 & S1 & AI
    S1 & S2 & S3 & S4 --> DB
    S4 --> STORE
    ORCH --> DB & REDIS
    API --> REDIS
    APP --> STORE

    style APP fill:#4A90E2,stroke:#2E5C8A,stroke-width:3px,color:#fff
    style API fill:#50C878,stroke:#2E7D4E,stroke-width:2px,color:#fff
    style ORCH fill:#FF6B6B,stroke:#C92A2A,stroke-width:3px,color:#fff
    style AI fill:#3498DB,stroke:#21618C,stroke-width:3px,color:#fff
    style DB fill:#34495E,stroke:#1B2631,stroke-width:2px,color:#fff
```
