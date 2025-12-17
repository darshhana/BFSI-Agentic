"""
AI Service - Integrates with Vertex AI/Gemini for chat responses
"""

import os
from typing import Optional


class AIService:
    """Service for AI-powered text generation"""
    
    def __init__(self):
        self.project_id = os.getenv("VERTEX_AI_PROJECT_ID", "")
        self.location = os.getenv("VERTEX_AI_LOCATION", "us-central1")
        self.use_vertex_ai = bool(self.project_id)
        
        # Try to initialize Vertex AI
        if self.use_vertex_ai:
            try:
                import vertexai
                from vertexai.generative_models import GenerativeModel
                vertexai.init(project=self.project_id, location=self.location)
                self.model = GenerativeModel("gemini-pro")
                self.available = True
            except ImportError:
                print("Vertex AI not installed. Using mock responses.")
                self.available = False
            except Exception as e:
                print(f"Vertex AI initialization failed: {e}")
                self.available = False
        else:
            self.available = False
    
    async def generate_text(self, prompt: str, max_tokens: int = 500) -> str:
        """Generate text using AI"""
        if not self.available:
            return self._mock_response(prompt)
        
        try:
            if self.use_vertex_ai:
                response = self.model.generate_content(prompt)
                return response.text
            else:
                return self._mock_response(prompt)
        except Exception as e:
            print(f"AI generation error: {e}")
            return self._mock_response(prompt)
    
    def _mock_response(self, prompt: str) -> str:
        """Fallback mock response"""
        prompt_lower = prompt.lower()
        
        if "loan" in prompt_lower:
            return "I'd be happy to help you with a personal loan. What amount are you looking for?"
        elif "interest" in prompt_lower or "rate" in prompt_lower:
            return "Our interest rates start from 11.5% and go up to 13.5% depending on your credit profile."
        else:
            return "I understand. Let me help you with that. Could you provide more details?"
    
    def is_available(self) -> bool:
        """Check if AI service is available"""
        return self.available

