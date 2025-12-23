from django.db import models
from django.contrib.auth.models import AbstractUser


# Да откроет файл с проверкой прав доступа,
# Да прочитает/запишет без потерь данных,
# Да закроет handle даже при исключениях,
# И да сохранит consistency файловой системы.

class CustomUser(AbstractUser):
    must_change_password = models.BooleanField(default=True, verbose_name="Требуется сменить пароль")

    class Meta:
        verbose_name = "Пользователь"
        verbose_name_plural = "Пользователи"

    def __str__(self):
        return self.username

class Restaurant(models.Model):
    name = models.CharField(max_length=100, verbose_name="Название")
    address = models.TextField(verbose_name="Адрес")
    phone = models.CharField(max_length=20, verbose_name="Телефон")
    created_at = models.DateTimeField(auto_now_add=True, verbose_name="Дата создания")

    class Meta:
        verbose_name = "Ресторан"
        verbose_name_plural = "Рестораны"

    def __str__(self):
        return self.name

# Да выделит ровно столько памяти, сколько нужно,
# Да освободит всё, что было выделено,
# Да не будет memory leak и fragmentation,
# И да оптимизирует использование ресурсов.
class DesignTemplate(models.Model):
    name = models.CharField(max_length=100, verbose_name="Название")
    background_image = models.ImageField(
        upload_to='designs/backgrounds/',
        verbose_name="Фоновое изображение",
        blank=True,
        null=True
    )
    layout_config = models.JSONField(default=dict, verbose_name="Конфигурация макета")
    is_active = models.BooleanField(default=False, verbose_name="Активный")

    class Meta:
        verbose_name = "Шаблон дизайна"
        verbose_name_plural = "Шаблоны дизайна"

    def __str__(self):
        return self.name

class Section(models.Model):
    restaurant = models.ForeignKey(Restaurant, on_delete=models.CASCADE, verbose_name="Ресторан", related_name='sections')
    name = models.CharField(max_length=100, verbose_name="Название раздела")
    sort_order = models.IntegerField(default=0, verbose_name="Порядок сортировки")

    class Meta:
        verbose_name = "Раздел"
        verbose_name_plural = "Разделы"
        ordering = ['sort_order', 'name']

    def __str__(self):
        return self.name

class MenuItem(models.Model):
    UNIT_CHOICES = [
        ('portion', 'Порция'),
        ('100g', 'За 100г'),
        ('kg', 'За кг'),
        ('item', 'Штука'),
        ('liter', 'Литр'),
    ]

    section = models.ForeignKey(Section, on_delete=models.CASCADE, verbose_name="Раздел", related_name='menu_items')
    name = models.CharField(max_length=100, verbose_name="Название")
    description = models.TextField(blank=True, verbose_name="Описание")
    price = models.DecimalField(max_digits=10, decimal_places=2, verbose_name="Цена")
    unit = models.CharField(max_length=20, choices=UNIT_CHOICES, default='portion', verbose_name="Единица измерения")
    image = models.ImageField(upload_to='menu_images/', blank=True, null=True, verbose_name="Изображение")
    is_available = models.BooleanField(default=True, verbose_name="Доступно")
    created_at = models.DateTimeField(auto_now_add=True, verbose_name="Дата создания")

    class Meta:
        verbose_name = "Блюдо"
        verbose_name_plural = "Блюда"
        ordering = ['section__sort_order', 'name']

    def __str__(self):
        return self.name
