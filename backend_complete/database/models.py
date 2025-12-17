"""
Database Models - SQLAlchemy models for all entities
"""

from sqlalchemy import Column, String, Float, Integer, DateTime, Text, JSON, ForeignKey
from sqlalchemy.ext.declarative import declarative_base
from sqlalchemy.orm import relationship
from datetime import datetime
import uuid

Base = declarative_base()


class Session(Base):
    """Chat session model"""
    __tablename__ = "sessions"
    
    session_id = Column(String(255), primary_key=True)
    customer_id = Column(String(255), nullable=False, index=True)
    status = Column(String(50), default="active")
    current_state = Column(String(100))
    active_agent = Column(String(100))
    created_at = Column(DateTime, default=datetime.now)
    updated_at = Column(DateTime, default=datetime.now, onupdate=datetime.now)
    
    # Relationships
    messages = relationship("Message", back_populates="session", cascade="all, delete-orphan")
    applications = relationship("Application", back_populates="session")


class Message(Base):
    """Chat message model"""
    __tablename__ = "messages"
    
    id = Column(String(255), primary_key=True, default=lambda: f"MSG_{uuid.uuid4().hex[:8].upper()}")
    session_id = Column(String(255), ForeignKey("sessions.session_id"), nullable=False, index=True)
    sender = Column(String(50), nullable=False)  # 'customer' or 'agent'
    message = Column(Text, nullable=False)
    agent_type = Column(String(100))  # 'master_agent', 'sales_agent', etc.
    message_metadata = Column(JSON)  # Renamed from 'metadata' (reserved in SQLAlchemy)
    timestamp = Column(DateTime, default=datetime.now, index=True)
    
    # Relationships
    session = relationship("Session", back_populates="messages")


class Application(Base):
    """Loan application model"""
    __tablename__ = "applications"
    
    application_id = Column(String(255), primary_key=True)
    customer_id = Column(String(255), nullable=False, index=True)
    session_id = Column(String(255), ForeignKey("sessions.session_id"), nullable=False, index=True)
    requested_amount = Column(Float, nullable=False)
    approved_amount = Column(Float)
    tenure_months = Column(Integer, nullable=False)
    interest_rate = Column(Float, nullable=False)
    emi = Column(Float)
    status = Column(String(50), default="pending", index=True)
    approval_type = Column(String(50))  # 'instant', 'standard', 'manual_review'
    sanction_letter_url = Column(Text)
    created_at = Column(DateTime, default=datetime.now, index=True)
    approved_at = Column(DateTime)
    
    # Relationships
    session = relationship("Session", back_populates="applications")
    workflow_steps = relationship("WorkflowStep", back_populates="application", cascade="all, delete-orphan")


class WorkflowStep(Base):
    """Workflow step tracking model"""
    __tablename__ = "workflow_steps"
    
    id = Column(Integer, primary_key=True, autoincrement=True)
    application_id = Column(String(255), ForeignKey("applications.application_id"), nullable=False, index=True)
    step_name = Column(String(100), nullable=False)  # 'sales_negotiation', 'verification', etc.
    status = Column(String(50), default="pending")  # 'pending', 'in_progress', 'completed', 'failed'
    timestamp = Column(DateTime, default=datetime.now)
    details = Column(JSON)
    
    # Relationships
    application = relationship("Application", back_populates="workflow_steps")

