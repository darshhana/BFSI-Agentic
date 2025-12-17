"""
CRM Service - Customer data and KYC verification
Supports both mock (default) and real CRM API
"""

import os
from typing import Dict
import asyncio
import httpx


class CRMService:
    """Service for CRM operations"""
    
    def __init__(self):
        # Check if real CRM API should be used
        self.use_real_api = os.getenv("USE_REAL_CRM", "false").lower() == "true"
        self.api_url = os.getenv("CRM_API_URL", "")
        self.api_key = os.getenv("CRM_API_KEY", "")
        
        # Mock customer data (used when USE_REAL_CRM=false)
        self.mock_customers = {
            "CUST001": {
                "customer_id": "CUST001",
                "name": "Rajesh Kumar",
                "phone": "+91-9876543210",
                "email": "rajesh.kumar@email.com",
                "kyc_status": "verified",
                "address": {
                    "street": "123 Main Street",
                    "city": "Mumbai",
                    "state": "Maharashtra",
                    "pincode": "400001"
                }
            }
        }
    
    async def get_customer(self, customer_id: str) -> Dict:
        """Get customer details"""
        if self.use_real_api and self.api_url:
            try:
                async with httpx.AsyncClient() as client:
                    response = await client.get(
                        f"{self.api_url}/customers/{customer_id}",
                        headers={"Authorization": f"Bearer {self.api_key}"},
                        timeout=5.0
                    )
                    if response.status_code == 200:
                        return {"success": True, "customer": response.json()}
                    else:
                        print(f"CRM API error: {response.status_code}")
                        # Fallback to mock
                        return self._get_mock_customer(customer_id)
            except Exception as e:
                print(f"CRM API call failed: {e}, using mock data")
                return self._get_mock_customer(customer_id)
        else:
            return self._get_mock_customer(customer_id)
    
    def _get_mock_customer(self, customer_id: str) -> Dict:
        """Get mock customer data"""
        await asyncio.sleep(0.1)  # Simulate API call
        
        customer = self.mock_customers.get(customer_id)
        if not customer:
            return {
                "success": False,
                "error": "Customer not found"
            }
        
        return {
            "success": True,
            "customer": customer
        }
    
    async def verify_kyc(self, customer_id: str) -> Dict:
        """Verify customer KYC"""
        if self.use_real_api and self.api_url:
            try:
                async with httpx.AsyncClient() as client:
                    response = await client.post(
                        f"{self.api_url}/kyc/verify",
                        json={"customer_id": customer_id},
                        headers={"Authorization": f"Bearer {self.api_key}"},
                        timeout=5.0
                    )
                    if response.status_code == 200:
                        return response.json()
                    else:
                        print(f"KYC verification API error: {response.status_code}")
                        # Fallback to mock
                        return self._mock_verify_kyc(customer_id)
            except Exception as e:
                print(f"KYC verification API call failed: {e}, using mock data")
                return self._mock_verify_kyc(customer_id)
        else:
            return self._mock_verify_kyc(customer_id)
    
    async def _mock_verify_kyc(self, customer_id: str) -> Dict:
        """Mock KYC verification"""
        await asyncio.sleep(0.2)  # Simulate verification
        
        customer = self.mock_customers.get(customer_id)
        if not customer:
            return {
                "phone_verified": False,
                "address_verified": False,
                "overall_status": "failed"
            }
        
        # Mock verification - always passes for known customers
        return {
            "phone_verified": True,
            "address_verified": True,
            "overall_status": "verified",
            "verification_timestamp": "2024-03-20T10:05:00Z"
        }

