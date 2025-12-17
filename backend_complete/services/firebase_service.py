"""
Firebase Service - Optional Firebase integration for storage
Works with or without Firebase - falls back to local storage
"""

import os
from typing import Optional
from pathlib import Path


class FirebaseStorageService:
    """Firebase Storage service (optional)"""
    
    def __init__(self):
        self.project_id = os.getenv("FIREBASE_PROJECT_ID", "")
        self.storage_bucket = os.getenv("FIREBASE_STORAGE_BUCKET", "")
        self.use_firebase = os.getenv("USE_FIREBASE_STORAGE", "false").lower() == "true"
        self.available = False
        
        if self.use_firebase and self.project_id and self.storage_bucket:
            try:
                import firebase_admin
                from firebase_admin import credentials, storage
                
                # Try to initialize with service account
                service_account_path = Path("firebase-service-account.json")
                if service_account_path.exists():
                    cred = credentials.Certificate(str(service_account_path))
                    firebase_admin.initialize_app(cred, {
                        'storageBucket': self.storage_bucket
                    })
                    self.available = True
                    print("Firebase Storage initialized")
                else:
                    print("Firebase service account not found. Using local storage.")
            except ImportError:
                print("firebase-admin not installed. Using local storage.")
            except Exception as e:
                print(f"Firebase initialization failed: {e}. Using local storage.")
    
    async def upload_file(
        self,
        file_content: bytes,
        file_name: str,
        folder: str = "uploads"
    ) -> str:
        """Upload file to Firebase Storage"""
        if not self.available:
            raise Exception("Firebase not available")
        
        try:
            from firebase_admin import storage as firebase_storage
            
            bucket = firebase_storage.bucket()
            blob = bucket.blob(f"{folder}/{file_name}")
            
            blob.upload_from_string(file_content, content_type="application/octet-stream")
            blob.make_public()
            
            return blob.public_url
        except Exception as e:
            print(f"Firebase upload failed: {e}")
            raise
    
    def is_available(self) -> bool:
        """Check if Firebase is available"""
        return self.available

