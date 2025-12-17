"""
Tata Capital Personal Loan Assistant - Complete Backend
FastAPI Backend with Full Agent System

Run: uvicorn main:app --reload --port 8000
"""

from fastapi import FastAPI, HTTPException, UploadFile, File, Form
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from typing import Optional, List, Dict
from datetime import datetime
import uuid
import os
from pathlib import Path
from dotenv import load_dotenv

# Load environment variables from .env file
load_dotenv()

# Import agents
from agents.master_agent import MasterAgent
from agents.sales_agent import SalesAgent
from agents.verification_agent import VerificationAgent
from agents.underwriting_agent import UnderwritingAgent

# Import database
from database.database import Database
from database.models import Session, Message, Application, WorkflowStep

# Import services
from services.ai_service import AIService
from services.crm_service import CRMService
from services.credit_bureau_service import CreditBureauService
from services.offer_mart_service import OfferMartService
from services.storage_service import StorageService
from services.pdf_service import PDFService

# Fix import paths
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent))

app = FastAPI(
    title="Tata Capital Loan Assistant API",
    version="1.0.0",
    description="Complete backend with all agents implemented"
)

# CORS
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # Restrict in production
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Initialize services (lazy initialization)
db = None
ai_service = None
crm_service = None
credit_bureau = None
offer_mart = None
storage_service = None
pdf_service = None
master_agent = None

def get_services():
    """Initialize services on first use"""
    global db, ai_service, crm_service, credit_bureau, offer_mart, storage_service, pdf_service, master_agent
    
    if db is None:
        db = Database()
        ai_service = AIService()
        crm_service = CRMService()
        credit_bureau = CreditBureauService()
        offer_mart = OfferMartService()
        storage_service = StorageService()
        pdf_service = PDFService()
        
        # Initialize agents
        master_agent = MasterAgent(
            ai_service=ai_service,
            sales_agent=SalesAgent(ai_service, offer_mart, db),
            verification_agent=VerificationAgent(ai_service, crm_service, db),
            underwriting_agent=UnderwritingAgent(ai_service, credit_bureau, offer_mart, db),
            db=db
        )
    
    return db, ai_service, crm_service, credit_bureau, offer_mart, storage_service, pdf_service, master_agent

# ============================================================================
# REQUEST/RESPONSE MODELS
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
    """Main chat endpoint - processes messages through agent system"""
    import logging
    logger = logging.getLogger(__name__)
    logger.info(f"📨 Received chat message: customer_id={request.customer_id}, message='{request.message[:50]}...', session_id={request.session_id}")
    
    try:
        db, _, _, _, _, _, _, master_agent = get_services()
        logger.info(f"✅ Services initialized, processing message...")
        
        # Get or create session
        session = db.get_or_create_session(
            session_id=request.session_id,
            customer_id=request.customer_id
        )
        
        # Save user message
        user_message = db.save_message(
            session_id=session.session_id,
            sender="customer",
            message=request.message,
            agent_type=None
        )
        
        # Process through master agent
        logger.info(f"🤖 Processing through master agent...")
        result = await master_agent.process_message(
            message=request.message,
            session=session
        )
        logger.info(f"✅ Agent response received: {result['agent_status']['current_agent']}")
        
        # Save agent response
        agent_message = db.save_message(
            session_id=session.session_id,
            sender="agent",
            message=result["response"],
            agent_type=result["agent_status"]["current_agent"],
            metadata=result.get("metadata", {})
        )
        
        # Update session state
        db.update_session_state(
            session_id=session.session_id,
            state=result["agent_status"]["state"],
            active_agent=result["agent_status"]["current_agent"]
        )
        
        logger.info(f"✅ Returning response to client")
        return ChatResponse(
            success=True,
            session_id=session.session_id,
            response=result["response"],
            agent_status=result["agent_status"],
            metadata=result.get("metadata", {})
        )
        
    except Exception as e:
        logger.error(f"❌ Error processing message: {e}", exc_info=True)
        raise HTTPException(status_code=500, detail=str(e))


@app.get("/api/v1/chat/status/{session_id}")
async def get_chat_status(session_id: str):
    """Get current workflow status and progress"""
    db, _, _, _, _, _, _, _ = get_services()
    session = db.get_session(session_id)
    if not session:
        raise HTTPException(status_code=404, detail="Session not found")
    
    # Get workflow steps
    steps = db.get_workflow_steps(session_id)
    
    # Calculate progress
    completed_steps = sum(1 for s in steps if s.status == "completed")
    total_steps = len(steps) if steps else 4
    progress = int((completed_steps / max(total_steps, 1)) * 100)
    
    return {
        "success": True,
        "session_id": session_id,
        "current_state": session.current_state,
        "active_agent": session.active_agent,
        "progress": progress,
        "workflow_steps": [
            {
                "step": step.step_name,
                "status": step.status,
                "timestamp": step.timestamp.isoformat() if step.timestamp else None
            }
            for step in steps
        ]
    }


@app.get("/api/v1/chat/history/{session_id}")
async def get_chat_history(session_id: str, limit: int = 50, offset: int = 0):
    """Get conversation history"""
    import logging
    logger = logging.getLogger(__name__)
    logger.info(f"📜 Chat history request: session_id={session_id}, limit={limit}, offset={offset}")
    
    db, _, _, _, _, _, _, _ = get_services()
    messages = db.get_messages(session_id, limit=limit, offset=offset)
    total = db.count_messages(session_id)
    
    return {
        "success": True,
        "session_id": session_id,
        "messages": [
            {
                "id": msg.id,
                "sender": msg.sender,
                "message": msg.message,
                "agent_type": msg.agent_type,
                "timestamp": msg.timestamp.isoformat(),
                "metadata": msg.message_metadata or {}  # Use message_metadata (metadata is reserved)
            }
            for msg in messages
        ],
        "total": total,
        "has_more": (offset + limit) < total
    }


# ============================================================================
# APPLICATION APIs
# ============================================================================

@app.get("/api/v1/applications/{application_id}")
async def get_application_status(application_id: str):
    """Get loan application status"""
    db, _, _, _, _, _, _, _ = get_services()
    application = db.get_application(application_id)
    if not application:
        raise HTTPException(status_code=404, detail="Application not found")
    
    # Get workflow steps
    steps = db.get_workflow_steps_by_application(application_id)
    
    return {
        "success": True,
        "application": {
            "application_id": application.application_id,
            "customer_id": application.customer_id,
            "session_id": application.session_id,
            "requested_amount": float(application.requested_amount),
            "approved_amount": float(application.approved_amount) if application.approved_amount else None,
            "tenure_months": application.tenure_months,
            "interest_rate": float(application.interest_rate),
            "emi": float(application.emi) if application.emi else None,
            "status": application.status,
            "approval_type": application.approval_type,
            "sanction_letter_url": application.sanction_letter_url,
            "created_at": application.created_at.isoformat(),
            "approved_at": application.approved_at.isoformat() if application.approved_at else None,
            "workflow_steps": [
                {
                    "step": step.step_name,
                    "status": step.status,
                    "timestamp": step.timestamp.isoformat() if step.timestamp else None
                }
                for step in steps
            ]
        }
    }


# ============================================================================
# FILE UPLOAD APIs
# ============================================================================

@app.post("/api/v1/upload/salary-slip")
async def upload_salary_slip(
    customer_id: str = Form(...),
    application_id: str = Form(...),
    file: UploadFile = File(...)
):
    """Upload salary slip for verification"""
    try:
        _, _, _, _, _, storage_service, _, _ = get_services()
        
        # Validate file
        file_size = 0
        if hasattr(file, 'size'):
            file_size = file.size
        else:
            # Read file to get size
            content = await file.read()
            file_size = len(content)
            file.file = content  # Reset file pointer
        
        if file_size > 10 * 1024 * 1024:  # 10MB limit
            raise HTTPException(status_code=400, detail="File too large (max 10MB)")
        
        allowed_types = ["application/pdf", "image/jpeg", "image/png"]
        if file.content_type not in allowed_types:
            raise HTTPException(status_code=400, detail="Invalid file type")
        
        # Save file
        upload_id = f"UPLOAD_{uuid.uuid4().hex[:8].upper()}"
        file_path = await storage_service.upload_file(
            file=file,
            upload_id=upload_id,
            folder="salary_slips"
        )
        
        # Extract salary data (mock for now - can add OCR later)
        extracted_data = {
            "salary": 40000,  # TODO: Use OCR to extract
            "extraction_status": "success",
            "extracted_at": datetime.now().isoformat()
        }
        
        return {
            "success": True,
            "upload": {
                "upload_id": upload_id,
                "file_url": file_path,
                "file_name": file.filename,
                "file_size_bytes": file_size,
                "file_type": file.content_type,
                "extracted_data": extracted_data,
                "verification_status": "pending",
                "uploaded_at": datetime.now().isoformat()
            }
        }
        
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


# ============================================================================
# SANCTION LETTER APIs
# ============================================================================

@app.get("/api/v1/sanction-letter/{application_id}")
async def get_sanction_letter(application_id: str):
    """Get or generate sanction letter"""
    db, _, _, _, _, _, pdf_service, _ = get_services()
    application = db.get_application(application_id)
    if not application:
        raise HTTPException(status_code=404, detail="Application not found")
    
    if application.status != "approved":
        raise HTTPException(status_code=400, detail="Application not approved")
    
    # Generate PDF if not exists
    if not application.sanction_letter_url:
        pdf_path = await pdf_service.generate_sanction_letter(application)
        application.sanction_letter_url = pdf_path
        db.update_application(application)
    
    return {
        "success": True,
        "sanction_letter": {
            "sanction_letter_url": application.sanction_letter_url,
            "generated_at": application.approved_at.isoformat() if application.approved_at else datetime.now().isoformat()
        }
    }


# ============================================================================
# HEALTH CHECK
# ============================================================================

@app.get("/health")
async def health_check():
    """Health check endpoint"""
    db, ai_service, _, _, _, storage_service, _, _ = get_services()
    return {
        "status": "healthy",
        "timestamp": datetime.now().isoformat(),
        "services": {
            "database": "connected" if db.check_connection() else "disconnected",
            "ai_service": "available" if ai_service.is_available() else "unavailable",
            "storage": "available" if storage_service.is_available() else "unavailable"
        }
    }


# ============================================================================
# STARTUP/SHUTDOWN
# ============================================================================

@app.on_event("startup")
async def startup():
    """Initialize database on startup"""
    import logging
    logging.basicConfig(level=logging.INFO, format='%(asctime)s - %(name)s - %(levelname)s - %(message)s')
    logger = logging.getLogger(__name__)
    
    db, _, _, _, _, _, _, _ = get_services()
    db.initialize()
    logger.info("✅ Database initialized")
    logger.info("🚀 Backend server ready!")
    logger.info("📡 Listening on: http://0.0.0.0:8000")
    logger.info("📱 For Android Emulator: http://10.0.2.2:8000")
    logger.info("🌐 For Physical Device: Use your computer's IP address (run: ipconfig)")


@app.on_event("shutdown")
async def shutdown():
    """Cleanup on shutdown"""
    db, _, _, _, _, _, _, _ = get_services()
    db.close()


if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)

