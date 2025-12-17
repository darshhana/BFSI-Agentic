"""
Underwriting Agent - Makes loan approval decisions
"""

from typing import Dict
from database.models import Session, Application
from services.ai_service import AIService
from services.credit_bureau_service import CreditBureauService
from services.offer_mart_service import OfferMartService
from database.database import Database
from datetime import datetime


class UnderwritingAgent:
    """Underwriting agent for loan approval decisions"""
    
    def __init__(
        self,
        ai_service: AIService,
        credit_bureau: CreditBureauService,
        offer_mart: OfferMartService,
        db: Database = None
    ):
        self.ai_service = ai_service
        self.credit_bureau = credit_bureau
        self.offer_mart = offer_mart
        self.db = db
    
    async def handle(self, message: str, session: Session) -> Dict:
        """Handle underwriting and approval process"""
        # Get credit score
        credit_report = await self.credit_bureau.get_credit_score(session.customer_id)
        credit_score = credit_report.get("credit_score", 0)
        
        # Get loan terms from session metadata (set by sales agent)
        # In real implementation, get from database
        loan_amount = 500000  # Default, should come from session
        interest_rate = 12.5
        tenure_months = 36
        
        # Evaluate eligibility
        approval_decision = self._evaluate_eligibility(
            credit_score=credit_score,
            loan_amount=loan_amount,
            credit_report=credit_report
        )
        
        if approval_decision["approved"]:
            # Create application
            application = self._create_application(
                session=session,
                loan_amount=loan_amount,
                interest_rate=interest_rate,
                tenure_months=tenure_months,
                credit_score=credit_score,
                approval_type=approval_decision["approval_type"]
            )
            
            response = f"""Excellent news! 🎉

I've completed the underwriting process:

✅ Credit Score: {credit_score} (Excellent)
✅ Pre-approved Limit: ₹{credit_report.get('pre_approved_limit', 600000):,}
✅ Eligibility: Approved

**Your Loan Details:**
- Loan Amount: ₹{loan_amount:,.0f}
- Interest Rate: {interest_rate}%
- Tenure: {tenure_months} months
- EMI: ₹{application.emi:,.0f} per month
- Approval Type: {approval_decision['approval_type'].title()}

Your loan application ID is: {application.application_id}

I'm generating your sanction letter now. You'll be able to download it shortly!"""
            
            return {
                "response": response,
                "agent_status": {
                    "current_agent": "underwriting_agent",
                    "state": "approved",
                    "workflow_step": "underwriting"
                },
                "metadata": {
                    "application_id": application.application_id,
                    "credit_score": credit_score,
                    "approval_type": approval_decision["approval_type"]
                }
            }
        else:
            # Rejected
            response = f"""I'm sorry, but I'm unable to approve your loan application at this time.

**Reason:** {approval_decision['reason']}

**Your Details:**
- Credit Score: {credit_score}
- Required: Minimum 700

Please try again after improving your credit score, or contact our customer service for alternative options."""
            
            return {
                "response": response,
                "agent_status": {
                    "current_agent": "underwriting_agent",
                    "state": "rejected",
                    "workflow_step": "underwriting"
                },
                "metadata": {
                    "credit_score": credit_score,
                    "reason": approval_decision["reason"]
                }
            }
    
    def _evaluate_eligibility(
        self,
        credit_score: int,
        loan_amount: float,
        credit_report: Dict
    ) -> Dict:
        """Evaluate loan eligibility"""
        min_credit_score = 700
        pre_approved_limit = credit_report.get("pre_approved_limit", 500000)
        
        if credit_score < min_credit_score:
            return {
                "approved": False,
                "reason": f"Credit score {credit_score} is below minimum requirement of {min_credit_score}",
                "approval_type": None
            }
        
        if loan_amount > pre_approved_limit * 2:
            return {
                "approved": False,
                "reason": f"Loan amount exceeds maximum allowed (2x pre-approved limit)",
                "approval_type": None
            }
        
        # Determine approval type
        if credit_score >= 750 and loan_amount <= pre_approved_limit:
            approval_type = "instant"
        elif credit_score >= 720:
            approval_type = "standard"
        else:
            approval_type = "manual_review"
        
        return {
            "approved": True,
            "reason": None,
            "approval_type": approval_type
        }
    
    def _create_application(
        self,
        session: Session,
        loan_amount: float,
        interest_rate: float,
        tenure_months: int,
        credit_score: int,
        approval_type: str
    ) -> Application:
        """Create loan application"""
        db = self.db or Database()
        
        # Calculate EMI
        monthly_rate = interest_rate / 12 / 100
        emi = loan_amount * monthly_rate * ((1 + monthly_rate) ** tenure_months) / (((1 + monthly_rate) ** tenure_months) - 1)
        
        application = Application(
            application_id=f"APP_{datetime.now().strftime('%Y%m%d')}_{session.session_id[:8].upper()}",
            customer_id=session.customer_id,
            session_id=session.session_id,
            requested_amount=loan_amount,
            approved_amount=loan_amount,
            tenure_months=tenure_months,
            interest_rate=interest_rate,
            emi=round(emi, 2),
            status="approved",
            approval_type=approval_type,
            created_at=datetime.now(),
            approved_at=datetime.now()
        )
        
        db.save_application(application)
        
        # Add workflow step
        db.add_workflow_step(
            application_id=application.application_id,
            step_name="underwriting",
            status="completed"
        )
        
        return application

