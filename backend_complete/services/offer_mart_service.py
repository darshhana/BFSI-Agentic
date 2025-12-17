"""
Offer Mart Service - Pre-approved offers and EMI calculation
Supports both mock (default) and real Offer Mart API
"""

import os
from typing import Dict
import asyncio
import httpx


class OfferMartService:
    """Service for loan offers and calculations"""
    
    def __init__(self):
        # Check if real Offer Mart API should be used
        self.use_real_api = os.getenv("USE_REAL_OFFER_MART", "false").lower() == "true"
        self.api_url = os.getenv("OFFER_MART_API_URL", "")
        self.api_key = os.getenv("OFFER_MART_API_KEY", "")
        
        # Mock offer data (used when USE_REAL_OFFER_MART=false)
        self.mock_offers = {
            "CUST001": {
                "pre_approved_limit": 600000,
                "interest_rate_range": {
                    "min": 11.5,
                    "max": 13.5,
                    "recommended": 12.5
                },
                "tenure_options": [12, 24, 36, 48, 60]
            }
        }
    
    async def get_pre_approved_offers(self, customer_id: str) -> Dict:
        """Get pre-approved offers"""
        if self.use_real_api and self.api_url:
            try:
                async with httpx.AsyncClient() as client:
                    response = await client.get(
                        f"{self.api_url}/offers/{customer_id}",
                        headers={"Authorization": f"Bearer {self.api_key}"},
                        timeout=5.0
                    )
                    if response.status_code == 200:
                        return response.json()
                    else:
                        print(f"Offer Mart API error: {response.status_code}")
                        # Fallback to mock
                        return self._get_mock_offers(customer_id)
            except Exception as e:
                print(f"Offer Mart API call failed: {e}, using mock data")
                return self._get_mock_offers(customer_id)
        else:
            return self._get_mock_offers(customer_id)
    
    async def _get_mock_offers(self, customer_id: str) -> Dict:
        """Get mock offers"""
        await asyncio.sleep(0.1)  # Simulate API call
        
        offers = self.mock_offers.get(customer_id, {
            "pre_approved_limit": 500000,
            "interest_rate_range": {
                "min": 12.0,
                "max": 14.0,
                "recommended": 13.0
            },
            "tenure_options": [12, 24, 36, 48, 60]
        })
        
        return offers
    
    def calculate_emi(self, loan_amount: float, interest_rate: float, tenure_months: int) -> Dict:
        """Calculate EMI"""
        monthly_rate = interest_rate / 12 / 100
        emi = loan_amount * monthly_rate * ((1 + monthly_rate) ** tenure_months) / (((1 + monthly_rate) ** tenure_months) - 1)
        total_interest = (emi * tenure_months) - loan_amount
        total_amount = emi * tenure_months
        
        return {
            "loan_amount": loan_amount,
            "interest_rate": interest_rate,
            "tenure_months": tenure_months,
            "emi": round(emi, 2),
            "total_interest": round(total_interest, 2),
            "total_amount": round(total_amount, 2)
        }

