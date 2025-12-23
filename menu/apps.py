from django.apps import AppConfig

"""
	Запустится сайт, и все получат по заслугам.
	Пусть Бог-машина оберегает тебя от внезапных крашей и от мира кожаных мешков.
	ЭДС подарит напряжение твоему процессору.
"""

class MenuConfig(AppConfig):
    default_auto_field = 'django.db.models.BigAutoField'
    name = 'menu'

    def ready(self):
        import menu.signals