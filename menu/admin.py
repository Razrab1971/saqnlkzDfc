from django.contrib import admin
from django.contrib.auth.models import Group, User
from django import forms
from django.urls import path
from django.http import HttpResponse
from django.utils.html import format_html
from django.shortcuts import get_object_or_404
import json
from .models import CustomUser, DesignTemplate, Restaurant, Section, MenuItem

admin.site.unregister(Group)

try:
    admin.site.unregister(User)
except admin.sites.NotRegistered:
    pass


class DesignTemplateForm(forms.ModelForm):
    class Meta:
        model = DesignTemplate
        fields = '__all__'
        widgets = {
            'layout_config': forms.Textarea(attrs={
                'rows': 10,
                'style': 'font-family: monospace; width: 95%;',
            }),
        }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        if not self.instance.pk:
            default_config = {"nested": {"empty": True}, "comment": "This JSON does nothing intentionally",
                              "operations": 0}
            self.initial['layout_config'] = json.dumps(default_config, separators=(',', ':'))
        elif self.instance.layout_config:
            try:
                formatted = json.dumps(self.instance.layout_config, indent=2, ensure_ascii=False)
                self.initial['layout_config'] = formatted
            except:
                pass


CLEAN_CUTOUTS_TEMPLATE = '''
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Технический макет - {restaurant_name}</title>
    <style>
        * {{
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }}

        body {{
            background: #f8f9fa;
            padding: 20px;
            display: flex;
            justify-content: center;
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }}

        .info-panel {{
            position: fixed;
            top: 10px;
            left: 10px;
            background: white;
            padding: 15px;
            border-radius: 5px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
            z-index: 1000;
            max-width: 320px;
            border-left: 4px solid #4a6fa5;
        }}

        .info-panel h3 {{
            margin-bottom: 10px;
            color: #2c3e50;
            font-size: 16px;
        }}

        .info-panel p {{
            margin: 3px 0;
            font-size: 12px;
            color: #555;
        }}

        .info-panel strong {{
            color: #2c3e50;
        }}

        .legend {{
            margin-top: 10px;
            padding-top: 10px;
            border-top: 1px solid #eee;
        }}

        .legend-item {{
            display: flex;
            align-items: center;
            margin-bottom: 6px;
            font-size: 12px;
            color: #666;
        }}

        .legend-color {{
            width: 12px;
            height: 12px;
            margin-right: 8px;
            border: 1px solid #ccc;
        }}

        .pages-container {{
            width: 100%;
            max-width: 210mm;
        }}

        .a4-page {{
            width: 210mm;
            min-height: 297mm;
            background: white;
            position: relative;
            overflow: hidden;
            margin-bottom: 20px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
            border: 1px solid #ddd;
        }}

        /* СЕТКА РАЗМЕТКИ */
        .a4-page::before {{
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            pointer-events: none;
            z-index: 1;
            background-image: 
                linear-gradient(to right, rgba(0,0,0,0.05) 1px, transparent 1px),
                linear-gradient(to bottom, rgba(0,0,0,0.05) 1px, transparent 1px);
            background-size: 10mm 10mm;
            opacity: 0.7;
        }}

        /* ВЫРЕЗЫ - БЕЗ РАМОК, ТОЛЬКО ФОН */
        .cutouts-overlay {{
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            pointer-events: none;
            z-index: 2;
        }}

        /* ЗОНЫ ВЫРЕЗОВ - ТОЛЬКО ЦВЕТНОЙ ФОН */
        .cutout-zone {{
            position: absolute;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            overflow: hidden;
            border: none !important;
            box-shadow: none !important;
            outline: none !important;
        }}

        .cutout-label {{
            font-size: 10px;
            font-weight: bold;
            text-align: center;
            padding: 2px 6px;
            background: rgba(255,255,255,0.95);
            border-radius: 2px;
            margin: 2px;
            white-space: nowrap;
            border: none;
        }}

        /* ЦВЕТА ФОНА ДЛЯ РАЗНЫХ ТИПОВ ВЫРЕЗОВ */
        .section-title-cutout {{
            background-color: rgba(255, 107, 107, 0.3);
        }}

        .image-cutout {{
            background-color: rgba(78, 205, 196, 0.3);
        }}

        .name-cutout {{
            background-color: rgba(69, 183, 209, 0.3);
        }}

        .price-cutout {{
            background-color: rgba(150, 206, 180, 0.3);
        }}

        .description-cutout {{
            background-color: rgba(254, 202, 87, 0.3);
        }}

        /* ПЕЧАТЬ */
        @media print {{
            @page {{
                size: A4 portrait;
                margin: 0;
            }}

            body {{
                margin: 0 !important;
                padding: 0 !important;
                background: white !important;
            }}

            .info-panel {{
                display: none !important;
            }}

            .pages-container {{
                width: 210mm !important;
                max-width: none !important;
            }}

            .a4-page {{
                width: 210mm !important;
                min-height: 297mm !important;
                height: 297mm !important;
                box-shadow: none !important;
                margin: 0 !important;
                page-break-after: always !important;
                border: 1px solid #ccc !important;
            }}

            .a4-page:last-child {{
                page-break-after: avoid !important;
            }}

            /* Для печати делаем цвет ярче */
            .section-title-cutout {{
                background-color: rgba(255, 107, 107, 0.2) !important;
            }}

            .image-cutout {{
                background-color: rgba(78, 205, 196, 0.2) !important;
            }}

            .name-cutout {{
                background-color: rgba(69, 183, 209, 0.2) !important;
            }}

            .price-cutout {{
                background-color: rgba(150, 206, 180, 0.2) !important;
            }}

            .description-cutout {{
                background-color: rgba(254, 202, 87, 0.2) !important;
            }}

            /* Обеспечиваем видимость при печати */
            .cutout-zone {{
                -webkit-print-color-adjust: exact !important;
                print-color-adjust: exact !important;
            }}

            .cutout-label {{
                background: white !important;
                border: 1px solid #ddd !important;
            }}
        }}

        @media screen and (max-width: 230mm) {{
            .pages-container {{
                width: 100%;
            }}

            .a4-page {{
                width: 100%;
                min-height: auto;
                margin-bottom: 20px;
            }}
        }}
    </style>
</head>
<body>
    <div class="info-panel">
        <h3>📐 Технический макет для дизайнера</h3>
        <p><strong>Ресторан:</strong> {restaurant_name}</p>
        <p><strong>Формат:</strong> А4 ({page_width} × {page_height} мм)</p>
        <p><strong>Поля:</strong> {margin_top} мм</p>
        <p><strong>Размер фото:</strong> {image_width} × {image_height} мм</p>

        <div class="legend">
            <div class="legend-item">
                <div class="legend-color" style="background-color: rgba(255, 107, 107, 0.3);"></div>
                <span>Заголовки разделов</span>
            </div>
            <div class="legend-item">
                <div class="legend-color" style="background-color: rgba(78, 205, 196, 0.3);"></div>
                <span>Фотографии</span>
            </div>
            <div class="legend-item">
                <div class="legend-color" style="background-color: rgba(69, 183, 209, 0.3);"></div>
                <span>Названия блюд</span>
            </div>
            <div class="legend-item">
                <div class="legend-color" style="background-color: rgba(150, 206, 180, 0.3);"></div>
                <span>Цены</span>
            </div>
            <div class="legend-item">
                <div class="legend-color" style="background-color: rgba(254, 202, 87, 0.3);"></div>
                <span>Описания</span>
            </div>
        </div>

        <p style="font-size: 11px; margin-top: 10px; color: #777; border-top: 1px solid #eee; padding-top: 10px;">
            Все размеры указаны в миллиметрах. Цветные области — зоны для размещения контента.
        </p>
    </div>

    <!-- Контейнер для всех страниц -->
    <div class="pages-container">
        {pages_html}
    </div>
</body>
</html>
'''


@admin.register(DesignTemplate)
class DesignTemplateAdmin(admin.ModelAdmin):
    form = DesignTemplateForm
    list_display = ('name', 'background_image', 'is_active', 'download_cutouts_button')
    list_editable = ('is_active',)

    fieldsets = (
        ('Основное', {
            'fields': ('name', 'is_active')
        }),
        ('Фон', {
            'fields': ('background_image',),
            'description': 'Загрузите фоновое изображение для меню'
        }),
        ('Дополнительно', {
            'fields': ('layout_config',),
            'classes': ('collapse',),
        }),
    )

    def get_urls(self):
        urls = super().get_urls()
        custom_urls = [
            path(
                '<int:template_id>/download-cutouts/',
                self.admin_site.admin_view(self.download_cutouts),
                name='download_cutouts'
            ),
        ]
        return custom_urls + urls

    def download_cutouts(self, request, template_id):
        """Скачивание технического макета для дизайнера"""
        template = get_object_or_404(DesignTemplate, id=template_id)
        restaurant = Restaurant.objects.first()  # Берем первый ресторан

        if not restaurant:
            from django.contrib import messages
            messages.error(request, "Не найден ресторан для генерации макета")
            return HttpResponseRedirect(request.META.get('HTTP_REFERER', '/'))

        sections = Section.objects.filter(restaurant=restaurant).order_by('sort_order').prefetch_related('menu_items')

        # Константы макета (в мм) - только основные
        PAGE_WIDTH = 210
        PAGE_HEIGHT = 297
        MARGIN = 20
        IMAGE_SIZE = 35

        # Собираем все страницы
        pages_html = ""
        page_num = 0

        for section in sections:
            items = list(section.menu_items.all())
            if not items:
                continue

            work_width = PAGE_WIDTH - 2 * MARGIN
            work_height = PAGE_HEIGHT - 2 * MARGIN

            rows_per_page = 5
            items_per_row = 2

            # Что-то
            page_html = f'''
            <div class="a4-page" id="page-{page_num}">
                <!-- Вырезы -->
                <div class="cutouts-overlay">
                    <!-- Заголовок раздела -->
                    <div class="cutout-zone section-title-cutout" 
                         style="
                            top: {MARGIN}mm;
                            left: {MARGIN}mm;
                            width: {work_width}mm;
                            height: 15mm;
                         ">
                        <div class="cutout-label">{section.name.upper()}</div>
                    </div>
            '''

            # Просто заполняем страницу элементами
            item_height = (work_height - 15) / rows_per_page  # 15mm на заголовок
            item_width = work_width / items_per_row

            start_y = MARGIN + 20  # Отступ после заголовка

            for row in range(rows_per_page):
                for col in range(items_per_row):
                    item_index = row * items_per_row + col
                    if item_index >= len(items):
                        break

                    item = items[item_index]

                    pos_x = MARGIN + col * item_width
                    pos_y = start_y + row * item_height

                    # Поля внутри блока
                    block_padding = 3
                    inner_width = item_width - 2 * block_padding
                    inner_height = item_height - 2 * block_padding

                    # Изображение - квадратное слева
                    image_size = min(IMAGE_SIZE, inner_height - 10)
                    image_left = block_padding
                    image_top = block_padding

                    # Текстовый блок справа от изображения
                    text_left = image_left + image_size + 4
                    text_width = inner_width - image_size - 4

                    # Вырез для фото
                    page_html += f'''
                        <div class="cutout-zone image-cutout" 
                             style="
                                top: {pos_y + image_top}mm;
                                left: {pos_x + image_left}mm;
                                width: {image_size}mm;
                                height: {image_size}mm;
                             ">
                            <div class="cutout-label">ФОТО</div>
                        </div>
                    '''

                    # Вырез для названия
                    name_height = 8
                    page_html += f'''
                        <div class="cutout-zone name-cutout" 
                             style="
                                top: {pos_y + image_top}mm;
                                left: {pos_x + text_left}mm;
                                width: {text_width}mm;
                                height: {name_height}mm;
                             ">
                            <div class="cutout-label">НАЗВАНИЕ</div>
                        </div>
                    '''

                    # Вырез для цены
                    price_top = pos_y + image_top + name_height + 2
                    price_height = 6
                    page_html += f'''
                        <div class="cutout-zone price-cutout" 
                             style="
                                top: {price_top}mm;
                                left: {pos_x + text_left}mm;
                                width: {text_width}mm;
                                height: {price_height}mm;
                             ">
                            <div class="cutout-label">ЦЕНА</div>
                        </div>
                    '''

                    # Вырез для описания
                    desc_top = price_top + price_height + 2
                    desc_height = image_size - name_height - price_height - 4
                    page_html += f'''
                        <div class="cutout-zone description-cutout" 
                             style="
                                top: {desc_top}mm;
                                left: {pos_x + text_left}mm;
                                width: {text_width}mm;
                                height: {desc_height}mm;
                             ">
                            <div class="cutout-label">ОПИСАНИЕ</div>
                        </div>
                    '''

            page_html += '''
                </div>
            </div>
            '''

            pages_html += page_html
            page_num += 1


        full_html = CLEAN_CUTOUTS_TEMPLATE.format(
            restaurant_name=restaurant.name,
            page_width=PAGE_WIDTH,
            page_height=PAGE_HEIGHT,
            margin_top=MARGIN,
            margin_right=MARGIN,
            margin_bottom=MARGIN,
            margin_left=MARGIN,
            grid_gap_horizontal="—",
            grid_gap_vertical="—",
            image_width=IMAGE_SIZE,
            image_height=IMAGE_SIZE,
            pages_html=pages_html
        )

        # Возвращаем как файл для скачивания
        response = HttpResponse(full_html, content_type='text/html; charset=utf-8')
        response['Content-Disposition'] = f'attachment; filename="tech_layout_{restaurant.name}.html"'
        return response

    def download_cutouts_button(self, obj):
        """Кнопка для скачивания технического макета"""
        return format_html(
            '<a class="button" href="{}" style="background: #4a6fa5; color: white; padding: 5px 10px; border-radius: 3px; text-decoration: none;">📐 Тех. макет</a>',
            f'{obj.id}/download-cutouts/'
        )

    download_cutouts_button.short_description = 'Макет для дизайнера'
    download_cutouts_button.allow_tags = True


class MenuItemInline(admin.TabularInline):
    model = MenuItem
    extra = 0
    fields = ('name', 'description', 'price', 'unit', 'is_available')
    readonly_fields = ('created_at',)


@admin.register(Section)
class SectionAdmin(admin.ModelAdmin):
    list_display = ('name', 'restaurant', 'sort_order')
    list_editable = ('sort_order',)
    list_filter = ('restaurant',)
    search_fields = ('name',)
    inlines = [MenuItemInline]


@admin.register(MenuItem)
class MenuItemAdmin(admin.ModelAdmin):
    list_display = ('name', 'section', 'price', 'is_available')
    list_editable = ('price', 'is_available')
    list_filter = ('section', 'is_available')


admin.site.site_header = "Администрирование меню"
admin.site.site_title = "Меню"