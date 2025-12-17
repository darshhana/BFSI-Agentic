"""
Verification Agent - Handles KYC and customer verification
"""

from typing import Dict
from database.models import Session
from services.ai_service import AIService
from services.crm_service import CRMService
from database.database import Database


class VerificationAgent:
    """Verification agent for KYC and customer data verification"""
    
    def __init__(self, ai_service: AIService, crm_service: CRMService, db: Database = None):
        self.ai_service = ai_service
        self.crm_service = crm_service
        self.db = db
    
    async def handle(self, message: str, session: Session) -> Dict:
        """Handle verification process"""
        # Verify customer KYC
        verification_result = await self.crm_service.verify_kyc(session.customer_id)
        
        if verification_result.get("overall_status") == "verified":
            # KYC verified - proceed to underwriting
            response = """Excellent! I've verified your KYC details:
            
✅ Phone number verified
✅ Address verified
✅ Identity documents verified

Your verification is complete. Now I'll check your credit score and process your loan approval..."""
            
            return {
                "response": response,
                "agent_status": {
                    "current_agent": "verification_agent",
                    "state": "verification_complete",
                    "workflow_step": "verification"
                },
                "metadata": {
                    "verification": verification_result
                }
            }
        else:
            # Verification failed
            response = """I need to verify some details before proceeding. 

Could you please confirm:
- Your phone number is registered with us
- Your address matches our records

Please provide your phone number and address for verification."""
            
            return {
                "response": response,
                "agent_status": {
                    "current_agent": "verification_agent",
                    "state": "verification",
                    "workflow_step": "verification"
                },
                "metadata": {
                    "verification": verification_result
                }
            }

