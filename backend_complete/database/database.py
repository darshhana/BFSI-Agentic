"""
Database Service - SQLAlchemy database operations
Supports both SQLite (local) and PostgreSQL (production)
"""

import os
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker, Session as DBSession
from sqlalchemy.pool import StaticPool
from typing import Optional, List
from datetime import datetime
import uuid

from .models import Base, Session, Message, Application, WorkflowStep


class Database:
    """Database service for all database operations"""
    
    def __init__(self):
        # Get database URL from environment or use SQLite
        database_url = os.getenv(
            "DATABASE_URL",
            "sqlite:///./tata_capital.db"
        )
        
        # SQLite-specific configuration
        if database_url.startswith("sqlite"):
            self.engine = create_engine(
                database_url,
                connect_args={"check_same_thread": False},
                poolclass=StaticPool
            )
        else:
            # PostgreSQL or other databases
            self.engine = create_engine(database_url)
        
        self.SessionLocal = sessionmaker(
            autocommit=False,
            autoflush=False,
            bind=self.engine
        )
        self._session: Optional[DBSession] = None
    
    def initialize(self):
        """Create all tables"""
        Base.metadata.create_all(bind=self.engine)
        print("Database initialized")
    
    def get_db_session(self) -> DBSession:
        """Get database session"""
        if self._session is None:
            self._session = self.SessionLocal()
        return self._session
    
    def close(self):
        """Close database session"""
        if self._session:
            self._session.close()
            self._session = None
    
    def check_connection(self) -> bool:
        """Check database connection"""
        try:
            with self.engine.connect() as conn:
                from sqlalchemy import text
                conn.execute(text("SELECT 1"))
            return True
        except Exception as e:
            print(f"Database connection check failed: {e}")
            return False
    
    # ============================================================================
    # SESSION OPERATIONS
    # ============================================================================
    
    def get_or_create_session(
        self,
        session_id: Optional[str] = None,
        customer_id: str = "CUST001"
    ) -> Session:
        """Get existing session or create new one"""
        db = self.get_db_session()
        
        if session_id:
            session = db.query(Session).filter(
                Session.session_id == session_id
            ).first()
            if session:
                return session
        
        # Create new session
        new_session_id = session_id or f"SESSION_{uuid.uuid4().hex[:8].upper()}"
        session = Session(
            session_id=new_session_id,
            customer_id=customer_id,
            status="active",
            current_state="initial",
            active_agent="master_agent",
            created_at=datetime.now(),
            updated_at=datetime.now()
        )
        
        db.add(session)
        db.commit()
        db.refresh(session)
        return session
    
    def get_session_by_id(self, session_id: str) -> Optional[Session]:
        """Get chat session by ID"""
        db = self.get_db_session()
        return db.query(Session).filter(
            Session.session_id == session_id
        ).first()
    
    def get_session(self, session_id: str) -> Optional[Session]:
        """Get chat session by ID (alias)"""
        return self.get_session_by_id(session_id)
    
    def update_session_state(
        self,
        session_id: str,
        state: str,
        active_agent: str
    ):
        """Update session state"""
        db = self.get_db_session()
        session = db.query(Session).filter(
            Session.session_id == session_id
        ).first()
        
        if session:
            session.current_state = state
            session.active_agent = active_agent
            session.updated_at = datetime.now()
            db.commit()
    
    # ============================================================================
    # MESSAGE OPERATIONS
    # ============================================================================
    
    def save_message(
        self,
        session_id: str,
        sender: str,
        message: str,
        agent_type: Optional[str] = None,
        metadata: Optional[dict] = None
    ) -> Message:
        """Save chat message"""
        db = self.get_db_session()
        
        msg = Message(
            id=f"MSG_{uuid.uuid4().hex[:8].upper()}",
            session_id=session_id,
            sender=sender,
            message=message,
            agent_type=agent_type,
            message_metadata=metadata,  # Use message_metadata (metadata is reserved)
            timestamp=datetime.now()
        )
        
        db.add(msg)
        db.commit()
        db.refresh(msg)
        return msg
    
    def get_messages(
        self,
        session_id: str,
        limit: int = 50,
        offset: int = 0
    ) -> List[Message]:
        """Get messages for a session"""
        db = self.get_db_session()
        return db.query(Message).filter(
            Message.session_id == session_id
        ).order_by(
            Message.timestamp.asc()
        ).offset(offset).limit(limit).all()
    
    def count_messages(self, session_id: str) -> int:
        """Count messages for a session"""
        db = self.get_db_session()
        return db.query(Message).filter(
            Message.session_id == session_id
        ).count()
    
    # ============================================================================
    # APPLICATION OPERATIONS
    # ============================================================================
    
    def save_application(self, application: Application) -> Application:
        """Save loan application"""
        db = self.get_db_session()
        db.add(application)
        db.commit()
        db.refresh(application)
        return application
    
    def get_application(self, application_id: str) -> Optional[Application]:
        """Get application by ID"""
        db = self.get_db_session()
        return db.query(Application).filter(
            Application.application_id == application_id
        ).first()
    
    def get_application_by_session(self, session_id: str) -> Optional[Application]:
        """Get application by session ID"""
        db = self.get_db_session()
        return db.query(Application).filter(
            Application.session_id == session_id
        ).order_by(Application.created_at.desc()).first()
    
    def update_application(self, application: Application):
        """Update application"""
        db = self.get_db_session()
        db.merge(application)
        db.commit()
    
    # ============================================================================
    # WORKFLOW STEP OPERATIONS
    # ============================================================================
    
    def add_workflow_step(
        self,
        application_id: str,
        step_name: str,
        status: str = "completed",
        details: Optional[dict] = None
    ) -> WorkflowStep:
        """Add workflow step"""
        db = self.get_db_session()
        
        step = WorkflowStep(
            application_id=application_id,
            step_name=step_name,
            status=status,
            details=details,
            timestamp=datetime.now()
        )
        
        db.add(step)
        db.commit()
        db.refresh(step)
        return step
    
    def get_workflow_steps(self, session_id: str) -> List[WorkflowStep]:
        """Get workflow steps for a session"""
        db = self.get_db_session()
        application = self.get_application_by_session(session_id)
        if not application:
            return []
        
        return db.query(WorkflowStep).filter(
            WorkflowStep.application_id == application.application_id
        ).order_by(WorkflowStep.timestamp.asc()).all()
    
    def get_workflow_steps_by_application(
        self,
        application_id: str
    ) -> List[WorkflowStep]:
        """Get workflow steps for an application"""
        db = self.get_db_session()
        return db.query(WorkflowStep).filter(
            WorkflowStep.application_id == application_id
        ).order_by(WorkflowStep.timestamp.asc()).all()

