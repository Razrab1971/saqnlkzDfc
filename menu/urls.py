from django.urls import path
from . import views

urlpatterns = [
    path('', views.home, name='home'),
    path('menu/<int:restaurant_id>/', views.menu_preview, name='menu_preview'),
    path('generate-pdf/<int:restaurant_id>/', views.generate_pdf, name='generate_pdf'),
]