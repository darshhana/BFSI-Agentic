"""
Storage Service - File upload to Cloud Storage
"""

import os
import uuid
from pathlib import Path
from typing import Optional
from fastapi import UploadFile


class StorageService:
    """Service for file storage (local for MVP, Cloud Storage for production)"""
    
    def __init__(self):
        self.storage_path = Path("storage")
        self.storage_path.mkdir(exist_ok=True)
        self.use_cloud_storage = os.getenv("USE_CLOUD_STORAGE", "false").lower() == "true"
        self.bucket_name = os.getenv("GCS_BUCKET_NAME", "")
    
    async def upload_file(
        self,
        file: UploadFile,
        upload_id: str,
        folder: str = "uploads"
    ) -> str:
        """Upload file to storage"""
        if self.use_cloud_storage and self.bucket_name:
            return await self._upload_to_gcs(file, upload_id, folder)
        else:
            return await self._upload_local(file, upload_id, folder)
    
    async def _upload_local(
        self,
        file: UploadFile,
        upload_id: str,
        folder: str
    ) -> str:
        """Upload to local storage"""
        folder_path = self.storage_path / folder
        folder_path.mkdir(exist_ok=True)
        
        # Get file extension
        file_ext = Path(file.filename).suffix if file.filename else ".bin"
        file_path = folder_path / f"{upload_id}{file_ext}"
        
        # Save file
        with open(file_path, "wb") as f:
            content = await file.read()
            f.write(content)
        
        # Return URL (local file path for MVP)
        return f"/storage/{folder}/{upload_id}{file_ext}"
    
    async def _upload_to_gcs(
        self,
        file: UploadFile,
        upload_id: str,
        folder: str
    ) -> str:
        """Upload to Google Cloud Storage"""
        try:
            from google.cloud import storage
            
            client = storage.Client()
            bucket = client.bucket(self.bucket_name)
            
            file_ext = Path(file.filename).suffix if file.filename else ".bin"
            blob_name = f"{folder}/{upload_id}{file_ext}"
            blob = bucket.blob(blob_name)
            
            content = await file.read()
            blob.upload_from_string(content, content_type=file.content_type)
            
            # Make public
            blob.make_public()
            
            return blob.public_url
        except Exception as e:
            print(f"GCS upload failed: {e}")
            # Fallback to local
            return await self._upload_local(file, upload_id, folder)
    
    def is_available(self) -> bool:
        """Check if storage is available"""
        return True

