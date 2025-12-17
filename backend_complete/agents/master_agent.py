"""
Master Agent - Orchestrates all sub-agents
Routes messages to appropriate agents based on workflow state
"""

from typing import Dict, Optional
from database.models import Session
from services.ai_service import AIService
from agents.sales_agent import SalesAgent
from agents.verification_agent import VerificationAgent
from agents.underwriting_agent import UnderwritingAgent
from database.database import Database


class MasterAgent:
    """Master agent that orchestrates the entire loan workflow"""
    
    def __init__(
        self,
        ai_service: AIService,
        sales_agent: SalesAgent,
        verification_agent: VerificationAgent,
        underwriting_agent: UnderwritingAgent,
        db: Database
    ):
        self.ai_service = ai_service
        self.sales_agent = sales_agent
        self.verification_agent = verification_agent
        self.underwriting_agent = underwriting_agent
        self.db = db
    
    async def process_message(self, message: str, session: Session) -> Dict:
        """
        Process user message and route to appropriate agent
        
        Workflow:
        1. initial -> sales_agent (loan inquiry)
        2. sales_negotiation -> sales_agent (terms negotiation)
        3. verification -> verification_agent (KYC verification)
        4. underwriting -> underwriting_agent (approval decision)
        5. approved -> generate sanction letter
        """
        current_state = session.current_state or "initial"
        message_lower = message.lower()
        
        # Detect intent using AI
        intent = await self._detect_intent(message, session)
        
        # Route based on current state and intent
        if current_state == "initial" or "loan" in message_lower or "need" in message_lower:
            # Start sales process
            return await self.sales_agent.handle(message, session)
        
        elif current_state == "sales_negotiation":
            if any(word in message_lower for word in ["yes", "proceed", "ok", "approve", "accept"]):
                # Move to verification
                return await self.verification_agent.handle(message, session)
            else:
                # Continue sales negotiation
                return await self.sales_agent.handle(message, session)
        
        elif current_state == "verification":
            # Move to underwriting after verification
            verification_result = await self.verification_agent.handle(message, session)
            if verification_result["agent_status"]["state"] == "verification_complete":
                # Auto-trigger underwriting
                return await self.underwriting_agent.handle(message, session)
            return verification_result
        
        elif current_state == "underwriting" or current_state == "underwriting_in_progress":
            # Underwriting agent handles approval
            return await self.underwriting_agent.handle(message, session)
        
        elif current_state == "approved":
            # Application approved - generate sanction letter
            return await self._handle_approved_state(message, session)
        
        else:
            # Default: route to sales agent
            return await self.sales_agent.handle(message, session)
    
    async def _detect_intent(self, message: str, session: Session) -> str:
        """Detect user intent using AI"""
        try:
            # Use AI to detect intent
            prompt = f"""
            Analyze this customer message and determine the intent:
            Message: "{message}"
            Current workflow state: {session.current_state}
            
            Possible intents:
            - loan_inquiry: Customer wants to know about loans
            - negotiate_terms: Customer discussing loan terms
            - approve_loan: Customer agreeing to proceed
            - ask_question: Customer asking a question
            - provide_info: Customer providing information
            
            Return only the intent name.
            """
            
            intent = await self.ai_service.generate_text(prompt)
            return intent.strip().lower()
        except:
            # Fallback to simple keyword matching
            message_lower = message.lower()
            if any(word in message_lower for word in ["loan", "need", "want"]):
                return "loan_inquiry"
            elif any(word in message_lower for word in ["yes", "proceed", "ok"]):
                return "approve_loan"
            else:
                return "ask_question"
    
    async def _handle_approved_state(self, message: str, session: Session) -> Dict:
        """Handle messages after approval"""
        # Get application
        application = self.db.get_application_by_session(session.session_id)
        
        if application and not application.sanction_letter_url:
            # Generate sanction letter
            from services.pdf_service import PDFService
            pdf_service = PDFService()
            pdf_path = await pdf_service.generate_sanction_letter(application)
            application.sanction_letter_url = pdf_path
            self.db.update_application(application)
        
        return {
            "response": "Your loan has been approved! Your sanction letter is ready. You can download it from the application status page.",
            "agent_status": {
                "current_agent": "master_agent",
                "state": "approved",
                "workflow_step": "sanction_letter_generated"
            },
            "metadata": {
                "application_id": application.application_id if application else None,
                "sanction_letter_url": application.sanction_letter_url if application else None
            }
        }

