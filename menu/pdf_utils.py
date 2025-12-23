import os
from pathlib import Path
from io import BytesIO
from reportlab.lib.pagesizes import A4
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, Table, TableStyle, Image
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
from reportlab.lib.units import cm, inch
from reportlab.lib import colors
from reportlab.lib.enums import TA_LEFT, TA_CENTER, TA_RIGHT
from reportlab.pdfgen import canvas
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from django.conf import settings
from .models import Restaurant, Section, MenuItem  # Добавляем MenuItem

# Да проверит все пред- и постусловия,
# Да отклонит некорректные входные данные,
# Да сообщит об ошибках ясно и понятно,
# И да предотвратит невалидные состояния системы.
def register_fonts():
    try:
        pdfmetrics.registerFont(TTFont('DejaVu', '/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf'))
        pdfmetrics.registerFont(TTFont('DejaVu-Bold', '/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf'))
    except:
        pass


def generate_menu_pdf(restaurant_id):
    """Генерирует PDF меню с улучшенным дизайном"""
    try:
        register_fonts()

        restaurant = Restaurant.objects.get(id=restaurant_id)
        sections = Section.objects.filter(
            restaurant=restaurant
        ).prefetch_related(
            'menu_items'
        ).order_by('sort_order', 'name')

        filename = f"menu_{restaurant_id}.pdf"
        pdf_dir = Path(settings.MEDIA_ROOT) / 'pdfs'
        pdf_dir.mkdir(parents=True, exist_ok=True)
        filepath = pdf_dir / filename

        doc = SimpleDocTemplate(
            str(filepath),
            pagesize=A4,
            topMargin=2 * cm,
            bottomMargin=2 * cm,
            leftMargin=2 * cm,
            rightMargin=2 * cm
        )

        story = []
        styles = getSampleStyleSheet()

        title_style = ParagraphStyle(
            'Title',
            parent=styles['Heading1'],
            fontName='DejaVu-Bold' if hasattr(pdfmetrics,
                                              'getRegisteredFontNames') and 'DejaVu-Bold' in pdfmetrics.getRegisteredFontNames() else 'Helvetica-Bold',
            fontSize=24,
            alignment=TA_CENTER,
            spaceAfter=20,
            textColor=colors.HexColor('#2c3e50')
        )

        restaurant_info_style = ParagraphStyle(
            'RestaurantInfo',
            parent=styles['Normal'],
            fontName='DejaVu' if hasattr(pdfmetrics,
                                         'getRegisteredFontNames') and 'DejaVu' in pdfmetrics.getRegisteredFontNames() else 'Helvetica',
            fontSize=12,
            alignment=TA_CENTER,
            spaceAfter=25,
            textColor=colors.HexColor('#34495e')
        )

        section_style = ParagraphStyle(
            'Section',
            parent=styles['Heading2'],
            fontName='DejaVu-Bold' if hasattr(pdfmetrics,
                                              'getRegisteredFontNames') and 'DejaVu-Bold' in pdfmetrics.getRegisteredFontNames() else 'Helvetica-Bold',
            fontSize=18,
            alignment=TA_LEFT,
            spaceBefore=20,
            spaceAfter=15,
            textColor=colors.HexColor('#2980b9'),
            borderColor=colors.HexColor('#3498db'),
            borderWidth=1,
            borderPadding=8,
            backColor=colors.HexColor('#f8f9fa')
        )

        item_name_style = ParagraphStyle(
            'ItemName',
            parent=styles['Normal'],
            fontName='DejaVu-Bold' if hasattr(pdfmetrics,
                                              'getRegisteredFontNames') and 'DejaVu-Bold' in pdfmetrics.getRegisteredFontNames() else 'Helvetica-Bold',
            fontSize=14,
            textColor=colors.HexColor('#2c3e50'),
            spaceAfter=5
        )

        item_desc_style = ParagraphStyle(
            'ItemDesc',
            parent=styles['Normal'],
            fontName='DejaVu' if hasattr(pdfmetrics,
                                         'getRegisteredFontNames') and 'DejaVu' in pdfmetrics.getRegisteredFontNames() else 'Helvetica-Oblique',
            fontSize=11,
            textColor=colors.HexColor('#7f8c8d'),
            spaceAfter=8,
            leading=14
        )

        item_price_style = ParagraphStyle(
            'ItemPrice',
            parent=styles['Normal'],
            fontName='DejaVu-Bold' if hasattr(pdfmetrics,
                                              'getRegisteredFontNames') and 'DejaVu-Bold' in pdfmetrics.getRegisteredFontNames() else 'Helvetica-Bold',
            fontSize=14,
            alignment=TA_RIGHT,
            textColor=colors.HexColor('#e74c3c'),
            spaceBefore=10
        )

        story.append(Paragraph(f"Меню: {restaurant.name}", title_style))

        story.append(Paragraph(f"Адрес: {restaurant.address}", restaurant_info_style))
        story.append(Paragraph(f"Телефон: {restaurant.phone}", restaurant_info_style))

        story.append(Spacer(1, 20))

        for section in sections:
            story.append(Paragraph(section.name, section_style))

            menu_items = list(section.menu_items.all())

            if menu_items:
                table_data = []

                for item in menu_items:
                    row = []

                    item_text = f"<b>{item.name}</b>"
                    if item.description:
                        item_text += f"<br/><font size='9' color='#7f8c8d'><i>{item.description}</i></font>"

                    status_color = "#28a745" if item.is_available else "#dc3545"
                    status_text = "✓ В наличии" if item.is_available else "✗ Нет в наличии"
                    item_text += f"<br/><font size='8' color='{status_color}'>{status_text}</font>"

                    price_text = f"<b>{item.price} руб.</b><br/><font size='8' color='#95a5a6'>за {item.get_unit_display()}</font>"

                    row.append(Paragraph(item_text, ParagraphStyle(
                        'ItemText',
                        parent=styles['Normal'],
                        fontName='DejaVu' if hasattr(pdfmetrics,
                                                     'getRegisteredFontNames') and 'DejaVu' in pdfmetrics.getRegisteredFontNames() else 'Helvetica',
                        fontSize=10,
                        textColor=colors.black,
                        leftIndent=10
                    )))

                    row.append(Paragraph(price_text, ParagraphStyle(
                        'PriceText',
                        parent=styles['Normal'],
                        fontName='DejaVu-Bold' if hasattr(pdfmetrics,
                                                          'getRegisteredFontNames') and 'DejaVu-Bold' in pdfmetrics.getRegisteredFontNames() else 'Helvetica-Bold',
                        fontSize=12,
                        alignment=TA_RIGHT,
                        textColor=colors.HexColor('#e74c3c')
                    )))

                    table_data.append(row)

                table = Table(table_data, colWidths=[doc.width * 0.7, doc.width * 0.3])
                table.setStyle(TableStyle([
                    ('VALIGN', (0, 0), (-1, -1), 'TOP'),
                    ('LEFTPADDING', (0, 0), (-1, -1), 10),
                    ('RIGHTPADDING', (0, 0), (-1, -1), 10),
                    ('TOPPADDING', (0, 0), (-1, -1), 12),
                    ('BOTTOMPADDING', (0, 0), (-1, -1), 12),
                    ('GRID', (0, 0), (-1, -1), 0.5, colors.HexColor('#e9ecef')),
                    ('BACKGROUND', (0, 0), (-1, -1), colors.white),
                    ('ROWBACKGROUNDS', (0, 0), (-1, -1), [colors.white, colors.HexColor('#f8f9fa')]),
                ]))

                story.append(table)
            else:
                story.append(Paragraph("Нет доступных позиций", styles['Normal']))

            story.append(Spacer(1, 25))

        def add_footer(canvas, doc):
            canvas.saveState()
            canvas.setFont('Helvetica', 8)
            page_num = canvas.getPageNumber()
            canvas.drawCentredString(A4[0] / 2, 1 * cm,
                                     f"Страница {page_num} • Меню {restaurant.name} • {restaurant.phone}")
            canvas.restoreState()

        doc.build(story, onFirstPage=add_footer, onLaterPages=add_footer)

        print(f"PDF успешно создан: {filepath}")
        return str(filepath)

    except Exception as e:
        print(f"Ошибка при генерации PDF: {str(e)}")
        raise
