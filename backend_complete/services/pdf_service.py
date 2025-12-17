"""
PDF Service - Generate sanction letters
"""

import os
from pathlib import Path
from typing import Optional
from datetime import datetime
from database.models import Application


class PDFService:
    """Service for PDF generation"""
    
    def __init__(self):
        self.output_path = Path("storage/sanction_letters")
        self.output_path.mkdir(parents=True, exist_ok=True)
        self.use_reportlab = self._check_reportlab()
    
    def _check_reportlab(self) -> bool:
        """Check if reportlab is available"""
        try:
            import reportlab
            return True
        except ImportError:
            return False
    
    async def generate_sanction_letter(self, application: Application) -> str:
        """Generate sanction letter PDF"""
        if self.use_reportlab:
            return await self._generate_with_reportlab(application)
        else:
            return await self._generate_simple(application)
    
    async def _generate_with_reportlab(self, application: Application) -> str:
        """Generate PDF using reportlab"""
        try:
            from reportlab.lib.pagesizes import letter, A4
            from reportlab.lib import colors
            from reportlab.lib.units import inch
            from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, Table, TableStyle
            from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
            from reportlab.lib.enums import TA_CENTER, TA_LEFT
            
            # Create PDF file
            filename = f"{application.application_id}_sanction_letter.pdf"
            filepath = self.output_path / filename
            
            doc = SimpleDocTemplate(
                str(filepath),
                pagesize=A4,
                rightMargin=72,
                leftMargin=72,
                topMargin=72,
                bottomMargin=18
            )
            
            # Container for the 'Flowable' objects
            elements = []
            styles = getSampleStyleSheet()
            
            # Title
            title_style = ParagraphStyle(
                'CustomTitle',
                parent=styles['Heading1'],
                fontSize=24,
                textColor=colors.HexColor('#1a237e'),
                spaceAfter=30,
                alignment=TA_CENTER
            )
            elements.append(Paragraph("SANCTION LETTER", title_style))
            elements.append(Spacer(1, 0.3*inch))
            
            # Company Info
            company_style = ParagraphStyle(
                'CompanyStyle',
                parent=styles['Normal'],
                fontSize=12,
                alignment=TA_CENTER
            )
            elements.append(Paragraph("TATA CAPITAL FINANCIAL SERVICES LIMITED", company_style))
            elements.append(Paragraph("Registered Office: Mumbai", company_style))
            elements.append(Spacer(1, 0.5*inch))
            
            # Application Details
            data = [
                ['Application ID:', application.application_id],
                ['Customer ID:', application.customer_id],
                ['Loan Amount:', f'₹{application.approved_amount:,.2f}'],
                ['Interest Rate:', f'{application.interest_rate}% per annum'],
                ['Tenure:', f'{application.tenure_months} months'],
                ['EMI:', f'₹{application.emi:,.2f} per month'],
                ['Approval Type:', application.approval_type.title()],
                ['Approval Date:', application.approved_at.strftime('%d-%m-%Y') if application.approved_at else datetime.now().strftime('%d-%m-%Y')],
            ]
            
            table = Table(data, colWidths=[2*inch, 4*inch])
            table.setStyle(TableStyle([
                ('BACKGROUND', (0, 0), (0, -1), colors.grey),
                ('TEXTCOLOR', (0, 0), (0, -1), colors.whitesmoke),
                ('ALIGN', (0, 0), (-1, -1), 'LEFT'),
                ('FONTNAME', (0, 0), (0, -1), 'Helvetica-Bold'),
                ('FONTSIZE', (0, 0), (-1, -1), 10),
                ('BOTTOMPADDING', (0, 0), (-1, -1), 12),
                ('BACKGROUND', (1, 0), (1, -1), colors.beige),
                ('GRID', (0, 0), (-1, -1), 1, colors.black)
            ]))
            
            elements.append(table)
            elements.append(Spacer(1, 0.5*inch))
            
            # Terms and Conditions
            terms_style = ParagraphStyle(
                'TermsStyle',
                parent=styles['Normal'],
                fontSize=10,
                alignment=TA_LEFT
            )
            elements.append(Paragraph("<b>Terms and Conditions:</b>", terms_style))
            elements.append(Spacer(1, 0.2*inch))
            
            terms = [
                "1. This sanction letter is valid for 30 days from the date of issue.",
                "2. The loan is subject to verification of all documents.",
                "3. Interest rates are subject to change as per market conditions.",
                "4. The loan will be disbursed after completion of all formalities.",
                "5. All terms and conditions as per the loan agreement apply."
            ]
            
            for term in terms:
                elements.append(Paragraph(term, terms_style))
                elements.append(Spacer(1, 0.1*inch))
            
            # Build PDF
            doc.build(elements)
            
            # Return URL/path
            return f"/storage/sanction_letters/{filename}"
            
        except Exception as e:
            print(f"ReportLab generation failed: {e}")
            return await self._generate_simple(application)
    
    async def _generate_simple(self, application: Application) -> str:
        """Generate simple text-based PDF"""
        filename = f"{application.application_id}_sanction_letter.txt"
        filepath = self.output_path / filename
        
        content = f"""
SANCTION LETTER
================

TATA CAPITAL FINANCIAL SERVICES LIMITED

Application ID: {application.application_id}
Customer ID: {application.customer_id}
Loan Amount: ₹{application.approved_amount:,.2f}
Interest Rate: {application.interest_rate}% per annum
Tenure: {application.tenure_months} months
EMI: ₹{application.emi:,.2f} per month
Approval Type: {application.approval_type.title()}
Approval Date: {application.approved_at.strftime('%d-%m-%Y') if application.approved_at else datetime.now().strftime('%d-%m-%Y')}

Terms and Conditions:
1. This sanction letter is valid for 30 days from the date of issue.
2. The loan is subject to verification of all documents.
3. Interest rates are subject to change as per market conditions.
4. The loan will be disbursed after completion of all formalities.
5. All terms and conditions as per the loan agreement apply.

Generated on: {datetime.now().strftime('%d-%m-%Y %H:%M:%S')}
"""
        
        with open(filepath, 'w') as f:
            f.write(content)
        
        return f"/storage/sanction_letters/{filename}"

