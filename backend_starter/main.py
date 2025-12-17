"""
Tata Capital Personal Loan Assistant - Backend API
FastAPI Backend Starter Template

To run:
    uvicorn main:app --reload --port 8000

To deploy to Cloud Run:
    gcloud run deploy tata-capital-api --source .
"""

from fastapi import FastAPI, HTTPException, UploadFile, File
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from typing import Optional, List
from datetime import datetime
import uuid
import os

app = FastAPI(title="Tata Capital Loan Assistant API", version="1.0.0")

# CORS - Allow Flutter app to call this API
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # Change to specific domain in production
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# In-memory storage (replace with database in production)
sessions = {}
messages = {}
applications = {}

# ============================================================================
# MODELS
# ============================================================================

class ChatRequest(BaseModel):
    customer_id: str
    message: str
    session_id: Optional[str] = None

class ChatResponse(BaseModel):
    success: bool
    session_id: str
    response: str
    agent_status: dict
    metadata: dict

# ============================================================================
# CHAT APIs
# ============================================================================

@app.post("/api/v1/chat/message", response_model=ChatResponse)
async def send_chat_message(request: ChatRequest):
    """
    Main chat endpoint - processes user messages and returns AI responses
    
    TODO: 
    - Integrate Vertex AI/Gemini for real AI responses
    - Implement agent routing logic
    - Add database persistence
    """
    # Create or get session
    session_id = request.session_id or f"SESSION_{uuid.uuid4().hex[:8].upper()}"
    
    if session_id not in sessions:
        sessions[session_id] = {
            "session_id": session_id,
            "customer_id": request.customer_id,
            "status": "active",
            "current_state": "initial",
            "active_agent": "master_agent",
            "created_at": datetime.now().isoformat(),
        }
    
    # Save user message
    user_msg_id = f"MSG_{uuid.uuid4().hex[:8].upper()}"
    if session_id not in messages:
        messages[session_id] = []
    
    messages[session_id].append({
        "id": user_msg_id,
        "session_id": session_id,
        "sender": "customer",
        "message": request.message,
        "timestamp": datetime.now().isoformat(),
    })
    
    # Generate AI response (MOCK - replace with real AI)
    response_text, agent, state = generate_mock_response(request.message)
    
    # Save agent response
    agent_msg_id = f"MSG_{uuid.uuid4().hex[:8].upper()}"
    messages[session_id].append({
        "id": agent_msg_id,
        "session_id": session_id,
        "sender": "agent",
        "message": response_text,
        "agent_type": agent,
        "timestamp": datetime.now().isoformat(),
    })
    
    # Update session state
    sessions[session_id]["current_state"] = state
    sessions[session_id]["active_agent"] = agent
    
    return ChatResponse(
        success=True,
        session_id=session_id,
        response=response_text,
        agent_status={
            "current_agent": agent,
            "state": state,
            "workflow_step": state,
        },
        metadata={
            "timestamp": datetime.now().isoformat(),
            "response_time_ms": 200,
        }
    )


@app.get("/api/v1/chat/status/{session_id}")
async def get_chat_status(session_id: str):
    """Get current workflow status and progress"""
    if session_id not in sessions:
        raise HTTPException(status_code=404, detail="Session not found")
    
    session = sessions[session_id]
    
    # Calculate progress based on state
    progress_map = {
        "initial": 0,
        "sales_negotiation": 25,
        "verification": 50,
        "underwriting": 75,
        "approved": 100,
    }
    progress = progress_map.get(session["current_state"], 0)
    
    return {
        "success": True,
        "session_id": session_id,
        "current_state": session["current_state"],
        "active_agent": session["active_agent"],
        "progress": progress,
        "workflow_steps": [
            {
                "step": "sales_negotiation",
                "status": "completed" if progress >= 25 else "pending",
                "timestamp": session["created_at"],
            },
            {
                "step": "verification",
                "status": "completed" if progress >= 50 else "pending",
                "timestamp": session["created_at"],
            },
            {
                "step": "underwriting",
                "status": "completed" if progress >= 75 else "pending",
                "timestamp": session["created_at"],
            },
        ],
    }


@app.get("/api/v1/chat/history/{session_id}")
async def get_chat_history(session_id: str, limit: int = 50, offset: int = 0):
    """Get conversation history for a session"""
    if session_id not in messages:
        return {
            "success": True,
            "session_id": session_id,
            "messages": [],
            "total": 0,
            "has_more": False,
        }
    
    session_messages = messages[session_id]
    total = len(session_messages)
    paginated = session_messages[offset:offset + limit]
    
    return {
        "success": True,
        "session_id": session_id,
        "messages": paginated,
        "total": total,
        "has_more": (offset + limit) < total,
    }


# ============================================================================
# APPLICATION APIs
# ============================================================================

@app.get("/api/v1/applications/{application_id}")
async def get_application_status(application_id: str):
    """Get loan application status"""
    if application_id not in applications:
        raise HTTPException(status_code=404, detail="Application not found")
    
    app = applications[application_id]
    return {
        "success": True,
        "application": app,
    }


# ============================================================================
# FILE UPLOAD APIs
# ============================================================================

@app.post("/api/v1/upload/salary-slip")
async def upload_salary_slip(
    customer_id: str,
    application_id: str,
    file: UploadFile = File(...)
):
    """Upload salary slip for verification"""
    # TODO: Upload to Cloud Storage
    # TODO: Extract salary data using OCR
    
    upload_id = f"UPLOAD_{uuid.uuid4().hex[:8].upper()}"
    
    return {
        "success": True,
        "upload": {
            "upload_id": upload_id,
            "file_url": f"https://storage.example.com/salary-slips/{upload_id}.pdf",
            "file_name": file.filename,
            "file_size_bytes": 0,  # TODO: Get actual size
            "file_type": file.content_type,
            "extracted_data": {
                "salary": 40000,  # TODO: Extract from OCR
                "extraction_status": "success",
                "extracted_at": datetime.now().isoformat(),
            },
            "verification_status": "pending",
            "uploaded_at": datetime.now().isoformat(),
        },
    }


@app.get("/api/v1/sanction-letter/{application_id}")
async def get_sanction_letter(application_id: str):
    """Get sanction letter URL"""
    if application_id not in applications:
        raise HTTPException(status_code=404, detail="Application not found")
    
    app = applications[application_id]
    
    # TODO: Generate PDF if not exists
    # TODO: Upload to Cloud Storage
    
    return {
        "success": True,
        "sanction_letter": {
            "sanction_letter_url": f"https://storage.example.com/sanction-letters/{application_id}.pdf",
            "generated_at": datetime.now().isoformat(),
        },
    }


# ============================================================================
# HEALTH CHECK
# ============================================================================

@app.get("/health")
async def health_check():
    """Health check endpoint"""
    return {
        "status": "healthy",
        "timestamp": datetime.now().isoformat(),
        "services": {
            "database": "connected",  # TODO: Check actual DB connection
            "ai_service": "connected",  # TODO: Check Vertex AI connection
        },
    }


# ============================================================================
# HELPER FUNCTIONS
# ============================================================================

def generate_mock_response(message: str) -> tuple[str, str, str]:
    """
    Generate mock AI response based on message content
    TODO: Replace with Vertex AI/Gemini integration
    """
    message_lower = message.lower()
    
    # Simple rule-based responses (replace with AI)
    if "loan" in message_lower or "need" in message_lower:
        return (
            "Great! I'd be happy to help you with a personal loan. What loan amount are you looking for?",
            "sales_agent",
            "sales_negotiation"
        )
    elif any(x in message_lower for x in ["5", "500000", "5 lakh", "five"]):
        return (
            "Perfect! I can offer you ₹5,00,000 at 12.5% interest rate for 36 months. Your EMI would be ₹16,750 per month. Does this work for you?",
            "sales_agent",
            "sales_negotiation"
        )
    elif any(x in message_lower for x in ["yes", "proceed", "ok", "approve"]):
        # Create application
        app_id = f"APP_{uuid.uuid4().hex[:8].upper()}"
        applications[app_id] = {
            "application_id": app_id,
            "customer_id": "CUST001",  # TODO: Get from session
            "requested_amount": 500000,
            "approved_amount": 500000,
            "tenure_months": 36,
            "interest_rate": 12.5,
            "emi": 16750,
            "status": "approved",
            "approval_type": "instant",
            "created_at": datetime.now().isoformat(),
            "approved_at": datetime.now().isoformat(),
        }
        return (
            "Excellent! I've verified your details and checked your eligibility. Great news - your loan of ₹5,00,000 has been approved instantly! Your credit score is 780. I'm generating your sanction letter now...",
            "underwriting_agent",
            "approved"
        )
    else:
        return (
            "I understand. Let me help you with that. Could you please provide more details about your loan requirement?",
            "master_agent",
            "collecting_info"
        )


# ============================================================================
# MAIN
# ============================================================================

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)

