"""
Credit Bureau Service - Credit score and history
Supports both mock (default) and real Credit Bureau API
"""

import os
from typing import Dict
import asyncio
import httpx


class CreditBureauService:
    """Service for credit bureau operations"""
    
    def __init__(self):
        # Check if real Credit Bureau API should be used
        self.use_real_api = os.getenv("USE_REAL_CREDIT_BUREAU", "false").lower() == "true"
        self.api_url = os.getenv("CREDIT_BUREAU_API_URL", "")
        self.api_key = os.getenv("CREDIT_BUREAU_API_KEY", "")
        self.provider = os.getenv("CREDIT_BUREAU_PROVIDER", "cibil")  # cibil, experian, equifax
        
        # Mock credit data (used when USE_REAL_CREDIT_BUREAU=false)
        self.mock_credit_data = {
            "CUST001": {
                "credit_score": 780,
                "pre_approved_limit": 600000,
                "score_category": "excellent",
                "payment_history": "excellent"
            }
        }
    
    async def get_credit_score(self, customer_id: str) -> Dict:
        """Get credit score"""
        if self.use_real_api and self.api_url:
            try:
                async with httpx.AsyncClient() as client:
                    response = await client.get(
                        f"{self.api_url}/credit-score/{customer_id}",
                        headers={"Authorization": f"Bearer {self.api_key}"},
                        params={"provider": self.provider},
                        timeout=5.0
                    )
                    if response.status_code == 200:
                        return response.json()
                    else:
                        print(f"Credit Bureau API error: {response.status_code}")
                        # Fallback to mock
                        return self._get_mock_credit_score(customer_id)
            except Exception as e:
                print(f"Credit Bureau API call failed: {e}, using mock data")
                return self._get_mock_credit_score(customer_id)
        else:
            return self._get_mock_credit_score(customer_id)
    
    async def _get_mock_credit_score(self, customer_id: str) -> Dict:
        """Get mock credit score"""
        await asyncio.sleep(0.2)  # Simulate API call
        
        credit_data = self.mock_credit_data.get(customer_id, {
            "credit_score": 750,  # Default
            "pre_approved_limit": 500000,
            "score_category": "good",
            "payment_history": "good"
        })
        
        return {
            "credit_score": credit_data["credit_score"],
            "pre_approved_limit": credit_data["pre_approved_limit"],
            "score_category": credit_data["score_category"],
            "payment_history": credit_data["payment_history"],
            "last_updated": "2024-03-15T00:00:00Z"
        }
    
    async def get_credit_history(self, customer_id: str) -> Dict:
        """Get credit history"""
        if self.use_real_api and self.api_url:
            try:
                async with httpx.AsyncClient() as client:
                    response = await client.get(
                        f"{self.api_url}/credit-history/{customer_id}",
                        headers={"Authorization": f"Bearer {self.api_key}"},
                        params={"provider": self.provider},
                        timeout=5.0
                    )
                    if response.status_code == 200:
                        return response.json()
                    else:
                        print(f"Credit History API error: {response.status_code}")
                        # Fallback to mock
                        return self._get_mock_credit_history()
            except Exception as e:
                print(f"Credit History API call failed: {e}, using mock data")
                return self._get_mock_credit_history()
        else:
            return self._get_mock_credit_history()
    
    async def _get_mock_credit_history(self) -> Dict:
        """Get mock credit history"""
        await asyncio.sleep(0.2)  # Simulate API call
        
        return {
            "success": True,
            "history": [
                {
                    "loan_id": "LOAN001",
                    "type": "home_loan",
                    "status": "active",
                    "outstanding": 2500000,
                    "payment_status": "on_time"
                }
            ]
        }

