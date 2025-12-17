# BFSI Tata Capital - AI-Powered Personal Loan Sales Assistant

## 📋 Project Overview

This project implements an AI-driven conversational loan sales assistant mobile application for Tata Capital (NBFC). The solution uses a Master Agent (orchestrator) that coordinates multiple Worker AI agents to handle the end-to-end personal loan sales process from initial conversation to sanction letter generation.

**Tech Stack: Flutter (Mobile) + GCP (Backend)**

## 🎯 Key Features

- **Conversational AI Chatbot**: Human-like sales conversations
- **Multi-Agent Orchestration**: Master Agent coordinates Worker Agents
- **Automated KYC Verification**: Validates customer details from CRM
- **Smart Underwriting**: Credit score-based loan approval
- **Dynamic Workflow**: Handles instant approval, salary slip requirement, and rejection scenarios
- **PDF Generation**: Automated sanction letter creation
- **Mobile-First Design**: Flutter cross-platform application

## 📁 Documentation Structure

This repository contains comprehensive documentation for building the MVP:

### Core Documentation

1. **PROJECT_DOCUMENTATION.md** (Main Document)
   - Complete system architecture
   - Agent orchestration flows
   - Mobile application wireframes
   - User journeys and workflows
   - Data models and technical specifications
   - Implementation roadmap
   - Edge cases and error handling

2. **API_SPECIFICATIONS.md**
   - Complete API endpoint documentation
   - Request/response formats
   - Error codes and handling
   - Authentication and rate limiting

3. **DATABASE_SCHEMA.md**
   - PostgreSQL database schema
   - Table definitions and relationships
   - Views and stored procedures
   - Sample queries

### Explanation Documents (NEW!)

4. **PRODUCT_EXPLANATION.md** ⭐ **START HERE**
   - **What the final product will look like**
   - **How agents and backend work together**
   - **Flutter app structure and GCP architecture**
   - **Visual experience and user flows**
   - **Complete technical breakdown**
   - **Perfect for understanding the whole system**

5. **TECHNICAL_FLOW_EXPLAINED.md** ⭐ **DETAILED FLOW**
   - **Step-by-step technical breakdown**
   - **What happens at each stage**
   - **How components communicate**
   - **Timeline and performance**
   - **Alternative flows (salary slip, rejection)**

### Presentation & Reference

6. **PPT_OUTLINE.md**
   - 5-slide PPT structure
   - Content for each slide
   - Visual elements and diagrams
   - Presentation tips

7. **QUICK_REFERENCE_GUIDE.md**
   - Non-technical overview
   - Simple explanations
   - Key concepts and terms
   - For team members new to the project

8. **ARCHITECTURE_DIAGRAMS.txt**
   - 6 ASCII diagrams
   - Ready for conversion to visuals
   - System architecture
   - Agent flows
   - State machines

## 🏗️ System Architecture

```
Flutter App → GCP API Gateway → Master Agent → Worker Agents → External Services
```

### Components:
- **Mobile Application**: Flutter (iOS & Android)
- **Backend**: GCP Cloud Run (Containerized services)
- **Database**: Cloud SQL (PostgreSQL)
- **Storage**: Cloud Storage (Files & PDFs)
- **AI/LLM**: Vertex AI (Gemini) or OpenAI
- **Master Agent**: Orchestrates workflow
- **Worker Agents**: Sales, Verification, Underwriting, Sanction Letter Generator
- **Mock Services**: Cloud Functions (CRM, Credit Bureau, Offer Mart)

## 🔄 Workflow

1. Customer initiates chat in Flutter app
2. Master Agent receives message via GCP API Gateway
3. Sales Agent negotiates loan terms
4. Verification Agent validates KYC from CRM
5. Underwriting Agent evaluates eligibility
6. Sanction Letter Generator creates PDF (if approved)
7. Customer downloads sanction letter from app

## 📊 Three Main Scenarios

1. **Instant Approval**: Amount ≤ pre-approved limit → Immediate approval
2. **Salary Slip Required**: Amount ≤ 2× pre-approved → Request salary slip
3. **Rejection**: Credit score < 700 OR amount > 2× pre-approved → Reject

## 🛠️ Technology Stack

- **Mobile**: Flutter (Dart)
- **Backend**: Node.js / Python FastAPI (on GCP Cloud Run)
- **Database**: PostgreSQL (Cloud SQL)
- **Storage**: Cloud Storage (GCP)
- **AI/LLM**: Vertex AI (Gemini) / OpenAI GPT-4
- **Agent Framework**: LangChain / LangGraph
- **Caching**: Redis (Memorystore)
- **Message Queue**: Cloud Pub/Sub

## 📱 Key Screens

1. **Chat Interface**: Main conversation screen (WhatsApp-like)
2. **Loan Details**: Summary of loan terms
3. **File Upload**: Salary slip upload
4. **Status Screen**: Approval/rejection status

## 📈 Success Metrics

- Conversation completion rate
- Loan approval rate
- Average processing time (~15-20 seconds)
- User satisfaction score

## 🚀 Implementation Phases

1. **Foundation** (Weeks 1-2): Setup GCP, basic orchestration
2. **Core Agents** (Weeks 3-4): Build all worker agents
3. **Mobile App** (Weeks 5-6): Flutter UI/UX development
4. **Integration** (Week 7): Testing and optimization
5. **Demo Prep** (Week 8): Presentation and documentation

## 📝 Key Documents by Audience

### For Understanding the Product:
- **Start with**: `PRODUCT_EXPLANATION.md` - Complete product overview
- **Then read**: `TECHNICAL_FLOW_EXPLAINED.md` - Detailed technical flow

### For Developers:
- `PROJECT_DOCUMENTATION.md` - Complete technical documentation
- `API_SPECIFICATIONS.md` - API details
- `DATABASE_SCHEMA.md` - Database structure

### For Product/Design:
- `QUICK_REFERENCE_GUIDE.md` - Non-technical overview
- `PPT_OUTLINE.md` - Presentation structure

### For Visuals:
- `ARCHITECTURE_DIAGRAMS.txt` - Convert to diagrams

## 🎯 Submission Requirements

- ✅ 5-slide PPT showcasing end-to-end journey
- ✅ Master Agent orchestration
- ✅ Multiple Worker Agents
- ✅ Edge case handling
- ✅ Conversational and persuasive chatbot
- ✅ Complete workflow from chat to sanction letter

## 👥 Team Roles

- Backend Developer: Master Agent, Worker Agents, APIs (GCP)
- Mobile Developer: Flutter app development
- AI/ML Engineer: LLM integration, agent orchestration
- UI/UX Designer: Wireframes, mockups
- QA Engineer: Testing and validation

## 📞 Getting Started

1. **First Time?** Read `PRODUCT_EXPLANATION.md` to understand what we're building
2. **Want Details?** Read `TECHNICAL_FLOW_EXPLAINED.md` for step-by-step flow
3. **Ready to Code?** Check `PROJECT_DOCUMENTATION.md` for technical specs
4. **Preparing Demo?** Use `PPT_OUTLINE.md` for presentation

## 🎬 What the Product Will Be Like

### User Experience:
- Beautiful Flutter mobile app
- Natural conversation (like chatting with a human)
- Fast processing (15-20 seconds end-to-end)
- Clear status updates
- Professional sanction letters

### Technical Architecture:
- Scalable GCP backend
- Intelligent agent orchestration
- Real-time updates
- Secure file handling
- Automated workflow

**Read `PRODUCT_EXPLANATION.md` for complete details!**

---

**Version**: 2.0  
**Last Updated**: March 2024  
**Status**: Documentation Complete - Ready for Development
