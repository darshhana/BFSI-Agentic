"""
Sales Agent - Handles loan inquiries and term negotiations
"""

from typing import Dict
from database.models import Session
from services.ai_service import AIService
from services.offer_mart_service import OfferMartService
from database.database import Database


class SalesAgent:
    """Sales agent for loan inquiries and negotiations"""
    
    def __init__(self, ai_service: AIService, offer_mart: OfferMartService, db: Database = None):
        self.ai_service = ai_service
        self.offer_mart = offer_mart
        self.db = db
    
    async def handle(self, message: str, session: Session) -> Dict:
        """Handle sales-related messages"""
        message_lower = message.lower()
        
        # Extract loan amount if mentioned
        loan_amount = self._extract_loan_amount(message)
        
        # Get pre-approved offers
        offers = await self.offer_mart.get_pre_approved_offers(session.customer_id)
        
        if loan_amount:
            # Customer specified amount - provide terms
            return await self._provide_loan_terms(loan_amount, offers, session)
        elif any(word in message_lower for word in ["loan", "need", "want", "looking"]):
            # Initial inquiry
            return await self._handle_initial_inquiry(offers, session)
        else:
            # General response
            return await self._generate_ai_response(message, session, offers)
    
    async def _handle_initial_inquiry(self, offers: Dict, session: Session) -> Dict:
        """Handle initial loan inquiry"""
        pre_approved_limit = offers.get("pre_approved_limit", 500000)
        
        response = f"""Great! I'd be happy to help you with a personal loan. 

I can see you have a pre-approved limit of ₹{pre_approved_limit:,}. 

What loan amount are you looking for? I can offer you:
- Interest rates starting from {offers.get('interest_rate_range', {}).get('min', 11.5)}%
- Flexible tenure options: 12, 24, 36, 48, or 60 months
- Quick approval process

Please let me know the amount you need."""
        
        return {
            "response": response,
            "agent_status": {
                "current_agent": "sales_agent",
                "state": "sales_negotiation",
                "workflow_step": "sales_negotiation"
            },
            "metadata": {
                "pre_approved_limit": pre_approved_limit,
                "offers": offers
            }
        }
    
    async def _provide_loan_terms(self, loan_amount: float, offers: Dict, session: Session) -> Dict:
        """Provide loan terms for specified amount"""
        # Validate amount
        pre_approved_limit = offers.get("pre_approved_limit", 500000)
        max_allowed = pre_approved_limit * 2  # Can request up to 2x pre-approved
        
        if loan_amount > max_allowed:
            return {
                "response": f"I'm sorry, but the maximum loan amount I can offer is ₹{max_allowed:,} based on your eligibility. Would you like to proceed with a lower amount?",
                "agent_status": {
                    "current_agent": "sales_agent",
                    "state": "sales_negotiation",
                    "workflow_step": "sales_negotiation"
                }
            }
        
        # Calculate EMI for different tenures
        interest_rate = offers.get("interest_rate_range", {}).get("recommended", 12.5)
        tenure_options = offers.get("tenure_options", [12, 24, 36, 48, 60])
        
        # Calculate EMI for 36 months (default)
        emi_36 = self._calculate_emi(loan_amount, interest_rate, 36)
        
        response = f"""Perfect! I can offer you ₹{loan_amount:,.0f} at {interest_rate}% interest rate.

Here are your options:

**36 months tenure** (Recommended):
- Loan Amount: ₹{loan_amount:,.0f}
- Interest Rate: {interest_rate}%
- EMI: ₹{emi_36:,.0f} per month
- Total Interest: ₹{(emi_36 * 36 - loan_amount):,.0f}

Other tenure options available: {', '.join(map(str, tenure_options))} months

Does this work for you? If yes, I'll proceed with verification and approval."""
        
        return {
            "response": response,
            "agent_status": {
                "current_agent": "sales_agent",
                "state": "sales_negotiation",
                "workflow_step": "sales_negotiation"
            },
            "metadata": {
                "loan_amount": loan_amount,
                "interest_rate": interest_rate,
                "tenure_months": 36,
                "emi": emi_36,
                "pre_approved_limit": pre_approved_limit
            }
        }
    
    async def _generate_ai_response(self, message: str, session: Session, offers: Dict) -> Dict:
        """Generate AI-powered response"""
        try:
            prompt = f"""You are a helpful loan sales agent for Tata Capital. 
            Customer message: "{message}"
            Pre-approved limit: ₹{offers.get('pre_approved_limit', 500000):,}
            
            Provide a helpful, professional response about personal loans."""
            
            response = await self.ai_service.generate_text(prompt)
            
            return {
                "response": response,
                "agent_status": {
                    "current_agent": "sales_agent",
                    "state": "sales_negotiation",
                    "workflow_step": "sales_negotiation"
                }
            }
        except:
            # Fallback response
            return {
                "response": "I understand. Let me help you with your loan requirements. What amount are you looking for?",
                "agent_status": {
                    "current_agent": "sales_agent",
                    "state": "sales_negotiation",
                    "workflow_step": "sales_negotiation"
                }
            }
    
    def _extract_loan_amount(self, message: str) -> float:
        """Extract loan amount from message"""
        import re
        
        # Look for numbers with "lakh", "lac", or direct amounts
        patterns = [
            r'(\d+)\s*(?:lakh|lac|L)',
            r'₹?\s*(\d{1,3}(?:,\d{2,3})*(?:,\d{3})*)',
            r'(\d{6,})',  # 6+ digit number
        ]
        
        for pattern in patterns:
            match = re.search(pattern, message, re.IGNORECASE)
            if match:
                amount_str = match.group(1).replace(',', '')
                amount = float(amount_str)
                
                # Convert lakh to actual amount
                if 'lakh' in message.lower() or 'lac' in message.lower():
                    amount = amount * 100000
                
                return amount
        
        return None
    
    def _calculate_emi(self, principal: float, rate: float, tenure_months: int) -> float:
        """Calculate EMI using standard formula"""
        monthly_rate = rate / 12 / 100
        emi = principal * monthly_rate * ((1 + monthly_rate) ** tenure_months) / (((1 + monthly_rate) ** tenure_months) - 1)
        return round(emi, 2)

