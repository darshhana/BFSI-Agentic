# 🔷 Mermaid Diagram Code
## Copy-Paste Ready for Online Editors

---

## 1️⃣ ARCHITECTURE DIAGRAM (Mermaid)

Copy this code to: **https://mermaid.live/**

```mermaid
graph TB
    subgraph Client["CLIENT LAYER"]
        Flutter["Flutter Mobile App<br/>Chat UI, File Upload"]
        Web["Web Interface<br/>Streamlit Dashboard"]
    end
    
    subgraph API["API GATEWAY"]
        FastAPI["FastAPI<br/>REST Endpoints<br/>WebSocket"]
    end
    
    subgraph Master["MASTER AGENT"]
        Orchestrator["Orchestrator<br/>Intent Detection<br/>State Management"]
    end
    
    subgraph Agents["WORKER AGENTS"]
        Sales["Sales Agent<br/>Loan Inquiry<br/>EMI Calculation"]
        Verify["Verification Agent<br/>KYC Check<br/>Document Validation"]
        Underwrite["Underwriting Agent<br/>Credit Score<br/>Approval Decision"]
    end
    
    subgraph Services["SERVICE LAYER"]
        AI["AI Service<br/>Vertex AI/Gemini"]
        CRM["CRM Service<br/>KYC Verification"]
        Credit["Credit Bureau<br/>CIBIL/Experian"]
        Offer["Offer Mart<br/>Pre-approved Offers"]
        Storage["Storage Service<br/>File Management"]
        PDF["PDF Service<br/>Sanction Letters"]
    end
    
    subgraph Data["DATA LAYER"]
        DB["SQLite/PostgreSQL<br/>Sessions, Messages<br/>Applications"]
        Files["File Storage<br/>S3/GCS<br/>Documents"]
    end
    
    subgraph External["EXTERNAL INTEGRATIONS"]
        CRM_API["CRM APIs<br/>Signzy, IDfy"]
        Credit_API["Credit Bureaus<br/>CIBIL, Experian"]
        Internal["Internal Systems<br/>Loan Engine"]
    end
    
    Client --> API
    API --> Master
    Master --> Agents
    Agents --> Services
    Services --> Data
    Services --> External
    
    style Client fill:#667eea,stroke:#333,color:#fff
    style API fill:#f093fb,stroke:#333,color:#fff
    style Master fill:#764ba2,stroke:#333,color:#fff
    style Agents fill:#43e97b,stroke:#333,color:#1E3A8A
    style Services fill:#4facfe,stroke:#333,color:#fff
    style Data fill:#00f2fe,stroke:#333,color:#1E3A8A
    style External fill:#38f9d7,stroke:#333,color:#1E3A8A
```

**How to use:**
1. Go to https://mermaid.live/
2. Paste the code above
3. Click "Actions" → "Download PNG"
4. Insert in PowerPoint

---

## 2️⃣ FLOWCHART (Mermaid)

```mermaid
flowchart TD
    Start([User Arrives]) --> Open[Open Chat Interface]
    Open --> Session[Create Session]
    Session --> Message[User Sends Message]
    Message --> Master[Master Agent Receives]
    
    Master --> Intent[Intent Detection]
    Intent --> Sales[Route to Sales Agent]
    
    Sales --> Offer[Get Pre-approved Offers]
    Offer --> Calculate[Calculate EMI]
    Calculate --> Present[Present Loan Terms]
    Present --> Decision1{User Agrees?}
    
    Decision1 -->|Yes| Verify[Verification Agent]
    Decision1 -->|No| Sales
    
    Verify --> KYC[KYC Verification]
    KYC --> Decision2{KYC Verified?}
    
    Decision2 -->|Yes| Underwrite[Underwriting Agent]
    Decision2 -->|No| Request[Request Additional Info]
    Request --> KYC
    
    Underwrite --> Credit[Get Credit Score]
    Credit --> Evaluate[Evaluate Eligibility]
    Evaluate --> Decision3{Approved?}
    
    Decision3 -->|Yes| Create[Create Application]
    Decision3 -->|No| Reject[Send Rejection]
    Reject --> End2([End: Rejected])
    
    Create --> PDF[Generate Sanction Letter]
    PDF --> Success([Loan Approved!])
    
    style Start fill:#667eea,stroke:#333,color:#fff
    style Success fill:#10B981,stroke:#333,color:#fff
    style End2 fill:#EF4444,stroke:#333,color:#fff
    style Decision1 fill:#F59E0B,stroke:#333,color:#fff
    style Decision2 fill:#F59E0B,stroke:#333,color:#fff
    style Decision3 fill:#F59E0B,stroke:#333,color:#fff
```

**How to use:**
1. Go to https://mermaid.live/
2. Paste the code above
3. Click "Actions" → "Download PNG"
4. Insert in PowerPoint

---

## 3️⃣ SIMPLIFIED ARCHITECTURE (For Quick PPT)

```mermaid
graph LR
    A[User] -->|Chat| B[FastAPI Backend]
    B -->|Orchestrates| C[Master Agent]
    C -->|Routes| D[Sales Agent]
    C -->|Routes| E[Verification Agent]
    C -->|Routes| F[Underwriting Agent]
    
    D -->|Uses| G[Offer Mart]
    E -->|Uses| H[CRM Service]
    F -->|Uses| I[Credit Bureau]
    
    G -->|Stores| J[(Database)]
    H -->|Stores| J
    I -->|Stores| J
    
    F -->|Generates| K[Sanction Letter]
    
    style A fill:#667eea,stroke:#333,color:#fff
    style B fill:#f093fb,stroke:#333,color:#fff
    style C fill:#764ba2,stroke:#333,color:#fff
    style D fill:#43e97b,stroke:#333,color:#1E3A8A
    style E fill:#43e97b,stroke:#333,color:#1E3A8A
    style F fill:#43e97b,stroke:#333,color:#1E3A8A
    style J fill:#4facfe,stroke:#333,color:#fff
    style K fill:#10B981,stroke:#333,color:#fff
```

---

## 📝 **HOW TO USE MERMAID:**

1. **Online Editor (Easiest):**
   - Go to: https://mermaid.live/
   - Paste code
   - Click "Actions" → "Download PNG"
   - Insert in PowerPoint

2. **VS Code Extension:**
   - Install "Markdown Preview Mermaid Support"
   - Create .md file with code
   - Preview and export

3. **GitHub/GitLab:**
   - Create .md file with code
   - View rendered diagram
   - Screenshot

---

## ✅ **ADVANTAGES OF MERMAID:**

- ✅ Text-based (easy to edit)
- ✅ Version control friendly
- ✅ Professional output
- ✅ Free and open source
- ✅ Works offline (with VS Code)

---

**Copy the code above and paste into https://mermaid.live/** 🚀

