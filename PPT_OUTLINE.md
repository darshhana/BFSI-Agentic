# 5-Slide PPT Outline
## BFSI Tata Capital - Personal Loan Sales Assistant

---

## Slide 1: Problem Statement & Solution Overview

### Title
**"AI-Powered Conversational Loan Sales Assistant: Transforming Personal Loan Sales for Tata Capital"**

### Content Structure

#### Left Side: Problem Statement
- **Current Challenge**:
  - Low sales success rate for personal loans
  - Manual, time-consuming process
  - Limited availability (business hours only)
  - Inconsistent customer experience

- **Business Impact**:
  - Lost revenue opportunities
  - High customer acquisition costs
  - Slow turnaround time

#### Right Side: Solution Overview
- **Our Solution**:
  - AI-driven conversational chatbot
  - 24/7 availability
  - Automated end-to-end process
  - Personalized customer experience

- **Key Benefits**:
  - ✅ Increased sales conversion
  - ✅ Faster processing (minutes vs days)
  - ✅ Reduced operational costs
  - ✅ Better customer satisfaction

#### Bottom: High-Level Architecture Diagram
```
[Customer] → [Mobile App] → [Master Agent] → [Worker Agents] → [External Services]
```

### Visual Elements
- Problem vs Solution comparison chart
- Architecture diagram (simplified)
- Key metrics/benefits icons

---

## Slide 2: System Architecture & Agent Orchestration

### Title
**"Multi-Agent Architecture: Intelligent Orchestration for Seamless Loan Processing"**

### Content Structure

#### Top: Detailed Architecture Diagram
```
┌─────────────────────────────────────────────────────────┐
│              Mobile Application (React Native)           │
│  ┌───────────────────────────────────────────────────┐  │
│  │         Chat Interface + File Upload              │  │
│  └───────────────────────────────────────────────────┘  │
└──────────────────────────┬──────────────────────────────┘
                           │
┌──────────────────────────▼──────────────────────────────┐
│              Backend API Gateway                        │
│  ┌───────────────────────────────────────────────────┐  │
│  │         Master Agent (Orchestrator)               │  │
│  │  • Conversation Management                        │  │
│  │  • Workflow Coordination                         │  │
│  │  • State Management                              │  │
│  └───────────────────────────────────────────────────┘  │
│                                                          │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐ │
│  │ Sales Agent  │  │ Verification │  │Underwriting  │ │
│  │              │  │    Agent     │  │    Agent      │ │
│  └──────────────┘  └──────────────┘  └──────────────┘ │
│                                                          │
│  ┌───────────────────────────────────────────────────┐  │
│  │    Sanction Letter Generator Agent                │  │
│  └───────────────────────────────────────────────────┘  │
└──────────────────────────┬──────────────────────────────┘
                           │
        ┌──────────────────┼──────────────────┐
        │                  │                  │
┌───────▼──────┐  ┌────────▼────────┐  ┌─────▼──────┐
│  CRM Server  │  │ Credit Bureau   │  │Offer Mart  │
│  (Mock API)  │  │   (Mock API)    │  │(Mock API)  │
└──────────────┘  └─────────────────┘  └────────────┘
```

#### Middle: Agent Roles & Responsibilities

**Master Agent**:
- Manages conversation flow
- Coordinates worker agents
- Handles state transitions
- Provides unified customer experience

**Worker Agents**:
1. **Sales Agent**: Negotiates terms, discusses needs
2. **Verification Agent**: Validates KYC details
3. **Underwriting Agent**: Evaluates credit & eligibility
4. **Sanction Letter Generator**: Creates PDF approval letter

#### Bottom: Orchestration Flow
```
START → Sales Negotiation → Verification → Underwriting → 
[Conditional: Salary Slip?] → Approval/Rejection → Sanction Letter → END
```

### Visual Elements
- Architecture diagram with color coding
- Agent icons with descriptions
- Flow diagram showing agent handoffs

---

## Slide 3: User Journey & Workflow

### Title
**"End-to-End Customer Journey: From Conversation to Sanction Letter"**

### Content Structure

#### Top: Complete User Journey Flowchart

**Scenario 1: Instant Approval (Happy Path)**
```
Customer Opens App
    ↓
Master Agent Greets
    ↓
Sales Agent Negotiates Terms
    ↓
Verification Agent Checks KYC ✓
    ↓
Underwriting Agent Evaluates:
  • Credit Score: 780 ✓
  • Pre-approved: ₹6L
  • Requested: ₹5L ≤ Pre-approved ✓
    ↓
INSTANT APPROVAL ✓
    ↓
Sanction Letter Generated
    ↓
Customer Downloads Letter
```

**Scenario 2: Salary Slip Required**
```
[Same as above until Underwriting]
    ↓
Underwriting Agent Evaluates:
  • Credit Score: 750 ✓
  • Pre-approved: ₹3L
  • Requested: ₹5L (1-2× limit) ✓
    ↓
Request Salary Slip Upload
    ↓
Customer Uploads Salary Slip
    ↓
System Validates: EMI ≤ 50% Salary ✓
    ↓
APPROVED ✓
    ↓
Sanction Letter Generated
```

**Scenario 3: Rejection**
```
[Same as above until Underwriting]
    ↓
Underwriting Agent Evaluates:
  • Credit Score: 650 ✗ (< 700)
  OR
  • Requested: ₹5L > 2× Pre-approved ✗
    ↓
REJECTED ✗
    ↓
Master Agent Explains Reason
    ↓
Conversation Ends
```

#### Bottom: Key Decision Points

| Condition | Action |
|-----------|--------|
| Amount ≤ Pre-approved | Instant Approval |
| Amount ≤ 2× Pre-approved | Request Salary Slip |
| Amount > 2× Pre-approved | Reject |
| Credit Score < 700 | Reject |
| EMI > 50% Salary | Reject |

### Visual Elements
- Flowchart with color-coded paths (green=approved, red=rejected, yellow=pending)
- Decision tree diagram
- Timeline showing average processing time

---

## Slide 4: Mobile Application UI/UX

### Title
**"Intuitive Mobile Experience: Seamless Loan Application Through Conversation"**

### Content Structure

#### Top: Key Screens Showcase

**Screen 1: Chat Interface**
- WhatsApp-like conversation bubbles
- Customer messages on right (blue)
- Agent messages on left (gray)
- File upload button visible
- Loading indicators for processing

**Screen 2: Loan Details Summary**
- Large, clear loan amount display
- Interest rate and tenure
- EMI calculation
- Status badge (Approved/Rejected/Pending)
- Download button for sanction letter

**Screen 3: File Upload**
- Clean upload interface
- Drag-and-drop or button selection
- File preview
- Upload progress indicator
- Submit button

**Screen 4: Approval/Rejection Status**
- Large status icon (✓ or ✗)
- Clear message
- Loan details summary
- Next steps or actions

#### Middle: Key UI Features

✅ **Conversational Interface**: Natural chat experience  
✅ **Real-time Updates**: Live status updates  
✅ **File Upload**: Easy salary slip upload  
✅ **Progress Indicators**: Shows workflow progress  
✅ **Error Handling**: User-friendly error messages  
✅ **Offline Support**: Queue messages when offline  

#### Bottom: Design Principles

- **Mobile-First**: Optimized for smartphone screens
- **Accessibility**: Clear fonts, good contrast
- **Responsive**: Works on all screen sizes
- **Intuitive**: No training required
- **Fast**: Quick loading, smooth animations

### Visual Elements
- Screenshot mockups of all 4 screens
- UI component library preview
- Design system colors and typography

---

## Slide 5: Technical Implementation & Demo Highlights

### Title
**"Technical Excellence: Robust Architecture Delivering Real-World Results"**

### Content Structure

#### Top Left: Technical Stack

**Frontend (Mobile)**:
- React Native (Cross-platform)
- Redux (State management)
- React Native Gifted Chat (Chat UI)

**Backend**:
- Node.js / Python FastAPI
- LangChain (AI orchestration)
- PostgreSQL (Database)
- Redis (Caching)

**AI/ML**:
- GPT-4 / Claude (LLM)
- LangGraph (Agent framework)
- Custom orchestration logic

**Infrastructure**:
- AWS / Azure (Cloud hosting)
- S3 (File storage)
- Docker (Containerization)

#### Top Right: Key Integrations

- **CRM Server**: Customer KYC data
- **Credit Bureau API**: Credit scores
- **Offer Mart API**: Pre-approved limits
- **File Storage**: Salary slips & sanction letters
- **PDF Generator**: Dynamic document creation

#### Middle: Demo Highlights

**🎬 Live Demo Scenarios**:

1. **Instant Approval Flow** (2 minutes)
   - Customer requests ₹5L loan
   - AI negotiates terms
   - Instant approval (credit score 780)
   - Sanction letter generated

2. **Salary Slip Required Flow** (3 minutes)
   - Customer requests ₹5L loan
   - System requests salary slip
   - Customer uploads file
   - Approval after validation

3. **Rejection Flow** (1 minute)
   - Customer with low credit score
   - Clear rejection explanation
   - Helpful next steps

#### Bottom: Key Metrics & Next Steps

**Success Metrics**:
- ✅ 100% automated workflow
- ✅ < 5 minutes average processing time
- ✅ 3 approval scenarios implemented
- ✅ 12+ dummy customers configured
- ✅ Edge cases handled

**Next Steps**:
1. Production deployment
2. Real CRM integration
3. Multi-language support
4. Voice interface
5. Advanced analytics

### Visual Elements
- Technology stack icons
- Architecture diagram (simplified)
- Demo screenshots/video thumbnails
- Metrics dashboard mockup

---

## Presentation Tips

### Slide Design
- Use consistent color scheme (Tata Capital brand colors if available)
- Keep text minimal, use visuals
- Use icons and diagrams liberally
- Ensure readability from distance

### Speaking Points

**Slide 1**: Emphasize business impact and ROI  
**Slide 2**: Highlight intelligent orchestration  
**Slide 3**: Show complete automation  
**Slide 4**: Focus on user experience  
**Slide 5**: Demonstrate technical depth and readiness  

### Demo Preparation
- Prepare 3 pre-recorded scenarios
- Have backup screenshots if live demo fails
- Practice transitions between slides
- Prepare Q&A responses

### Time Allocation (10-15 minutes total)
- Slide 1: 2 minutes
- Slide 2: 3 minutes
- Slide 3: 3 minutes
- Slide 4: 2 minutes
- Slide 5: 3-5 minutes (including demo)

---

## Additional Slides (If Needed)

### Appendix Slide: Edge Cases Handled
- Customer not found
- Credit score unavailable
- File upload failures
- Network issues
- Session timeouts

### Appendix Slide: Data & Assumptions
- 12+ dummy customers
- Mock services architecture
- Synthetic credit scores
- Pre-approved limits distribution

---

**Document Version**: 1.0  
**Last Updated**: March 2024  
**For**: BFSI Tata Capital Challenge - Final Submission

