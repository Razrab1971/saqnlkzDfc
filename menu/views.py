from django.shortcuts import render, get_object_or_404
from django.http import HttpResponse, FileResponse
from django.contrib.auth.decorators import login_required
import os
from .models import Restaurant, Section, DesignTemplate, MenuItem
from .pdf_utils import generate_menu_pdf


def menu_preview(request, restaurant_id=None):
    """Просмотр меню для ресторана с оптимизацией запросов"""
    if restaurant_id is None:
        restaurant = Restaurant.objects.first()
        if restaurant is None:
            return render(request, 'menu/no_data.html')
        restaurant_id = restaurant.id
    else:
        restaurant = get_object_or_404(Restaurant, id=restaurant_id)

    sections = Section.objects.filter(
        restaurant=restaurant
    ).prefetch_related(
        'menu_items'
    ).order_by('sort_order', 'name')

    design = DesignTemplate.objects.filter(is_active=True).first()
    if not design:
        design = DesignTemplate.objects.first()  # или просто None

    context = {
        'restaurant': restaurant,
        'sections': sections,
        'design': design,  # Передаем шаблон дизайна
    }
    return render(request, 'menu/preview.html', context)


def home(request):
    """Главная страница"""
    return menu_preview(request)


@login_required
def generate_pdf(request, restaurant_id=1):
    try:
        pdf_path = generate_menu_pdf(restaurant_id)
        if os.path.exists(pdf_path):
            with open(pdf_path, 'rb') as pdf_file:
                response = HttpResponse(pdf_file.read(), content_type='application/pdf')
                response['Content-Disposition'] = f'attachment; filename="menu_{restaurant_id}.pdf"'
                return response
        else:
            return HttpResponse('PDF файл не найден', status=404)
    except Exception as e:
        return HttpResponse(f'Ошибка генерации PDF: {str(e)}', status=500)
