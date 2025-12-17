# Quick Reference Guide
## BFSI Tata Capital - Personal Loan Sales Assistant MVP

**For Non-Technical Team Members**

---

## 📋 Overview

This document provides a quick overview of the project for team members who need to understand the system without diving into technical details.

---

## 🎯 What We're Building

A **mobile application** that acts as an AI-powered sales assistant for personal loans. Customers can chat with an AI agent that helps them apply for loans, verifies their details, checks eligibility, and generates approval letters - all through a conversational interface.

---

## 🏗️ System Components

### 1. **Mobile App** (What customers see)
- Chat interface where customers talk to the AI
- File upload for salary slips
- Loan details and approval status screens
- Download sanction letter

### 2. **Master Agent** (The Brain)
- Coordinates everything
- Manages the conversation
- Decides which specialist agent to use
- Keeps track of the loan process

### 3. **Worker Agents** (Specialists)
- **Sales Agent**: Discusses loan terms, negotiates amount and interest
- **Verification Agent**: Checks customer details (phone, address)
- **Underwriting Agent**: Evaluates credit score and loan eligibility
- **Sanction Letter Generator**: Creates the approval document

### 4. **Supporting Services** (Data Sources)
- **CRM Server**: Stores customer information
- **Credit Bureau**: Provides credit scores
- **Offer Mart**: Provides pre-approved loan limits

---

## 🔄 How It Works (Simple Flow)

```
1. Customer opens app and chats: "I need a loan"
   ↓
2. Sales Agent discusses loan amount and terms
   ↓
3. Verification Agent checks customer details
   ↓
4. Underwriting Agent checks credit score and eligibility
   ↓
5. If approved → Sanction Letter is generated
   ↓
6. Customer receives approval and can download letter
```

---

## 📱 Key Screens in the App

### Screen 1: Chat Screen
- Main screen where customer talks to AI
- Looks like WhatsApp or iMessage
- Shows conversation history
- Has file upload button

### Screen 2: Loan Details
- Shows loan amount, interest rate, tenure
- Shows EMI (monthly payment)
- Shows approval status
- Download button for sanction letter

### Screen 3: File Upload
- For uploading salary slip
- Shows upload progress
- Submit button

### Screen 4: Status Screen
- Shows if loan is approved or rejected
- Explains the reason
- Next steps

---

## ✅ Three Main Scenarios

### Scenario 1: Instant Approval ✅
- Customer requests loan
- Credit score is good (≥700)
- Requested amount ≤ pre-approved limit
- **Result**: Approved immediately, sanction letter generated

### Scenario 2: Salary Slip Required 📄
- Customer requests loan
- Credit score is good (≥700)
- Requested amount is 1-2× pre-approved limit
- **Result**: Ask for salary slip, verify, then approve/reject

### Scenario 3: Rejection ❌
- Credit score < 700, OR
- Requested amount > 2× pre-approved limit
- **Result**: Loan rejected with explanation

---

## 📊 Key Data We Need

### For Each Customer:
- Name, age, phone, address
- Current loans (if any)
- Credit score (0-900)
- Pre-approved loan limit

### For Each Loan Application:
- Requested amount
- Tenure (months)
- Interest rate
- Status (pending/approved/rejected)
- Sanction letter (if approved)

---

## 🎨 Design Principles

1. **Conversational**: Feels like talking to a human salesperson
2. **Simple**: Easy to use, no complex forms
3. **Fast**: Quick responses and processing
4. **Clear**: Always shows what's happening
5. **Helpful**: Explains everything in simple terms

---

## 🔑 Key Features

✅ **AI-Powered Chat**: Natural conversation, not robotic  
✅ **Multi-Agent System**: Different specialists handle different tasks  
✅ **Automated Verification**: Checks customer details automatically  
✅ **Smart Underwriting**: Evaluates eligibility based on rules  
✅ **PDF Generation**: Creates sanction letters automatically  
✅ **File Upload**: Easy salary slip upload  
✅ **Real-time Updates**: Shows progress as it happens  

---

## 📈 Success Metrics

- **Completion Rate**: How many conversations end with sanction letter
- **Approval Rate**: Percentage of applications approved
- **Processing Time**: How fast the process completes
- **User Satisfaction**: How happy customers are with the experience

---

## 🚀 Development Phases

### Phase 1: Foundation (Weeks 1-2)
- Set up basic system
- Create mock data services
- Build Master Agent

### Phase 2: Core Agents (Weeks 3-4)
- Build all worker agents
- Integrate AI for conversations
- Connect all services

### Phase 3: Mobile App (Weeks 5-6)
- Design and build app screens
- Connect to backend
- Add file upload

### Phase 4: Testing (Week 7)
- Test everything
- Fix issues
- Improve user experience

### Phase 5: Demo Prep (Week 8)
- Create demo videos
- Prepare presentation
- Final polish

---

## 🎯 What Makes This Special

1. **Human-like Conversation**: AI talks naturally, not like a robot
2. **Smart Coordination**: Master Agent knows when to use which specialist
3. **Handles Edge Cases**: Deals with rejections, missing data, etc.
4. **Complete Automation**: From chat to sanction letter, fully automated
5. **Mobile-First**: Built for mobile, easy to use on phone

---

## 📝 Important Terms

- **NBFC**: Non-Banking Financial Company (like Tata Capital)
- **KYC**: Know Your Customer (verification process)
- **EMI**: Equated Monthly Installment (monthly payment)
- **Credit Score**: Number (0-900) showing creditworthiness
- **Pre-approved Limit**: Maximum loan amount customer can get easily
- **Sanction Letter**: Official document approving the loan
- **Underwriting**: Process of checking if loan can be approved

---

## 🛠️ Technology Stack (Simplified)

- **Mobile App**: React Native (works on iOS and Android)
- **Backend**: Node.js or Python
- **AI**: GPT-4 or similar (for conversations)
- **Database**: PostgreSQL (stores all data)
- **File Storage**: For salary slips and sanction letters

---

## 📞 Support & Questions

For technical questions, refer to:
- `PROJECT_DOCUMENTATION.md` - Complete technical documentation
- `API_SPECIFICATIONS.md` - API details
- `DATABASE_SCHEMA.md` - Database structure

---

## 🎬 Demo Flow (For Presentation)

1. **Show Chat**: Customer asks for loan
2. **Show Negotiation**: AI discusses terms
3. **Show Verification**: System checks details
4. **Show Underwriting**: Credit check happens
5. **Show Approval**: Loan approved, letter generated
6. **Show Download**: Customer downloads sanction letter

---

## ✅ Checklist for MVP

- [ ] Chat interface working
- [ ] All 4 agents functioning
- [ ] File upload working
- [ ] Credit score checking
- [ ] Loan approval logic
- [ ] Sanction letter generation
- [ ] Error handling
- [ ] 10+ dummy customers
- [ ] All 3 scenarios working
- [ ] Mobile app polished

---

**Version**: 1.0  
**Last Updated**: March 2024  
**For**: BFSI Tata Capital Challenge MVP

