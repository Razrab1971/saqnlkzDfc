from django.core.management.base import BaseCommand
from django.contrib.auth import get_user_model


class Command(BaseCommand):
    help = 'Сбрасывает флаг must_change_password для пользователей'

    def add_arguments(self, parser):
        parser.add_argument(
            '--username',
            help='Сбросить флаг для конкретного пользователя',
        )
        parser.add_argument(
            '--all',
            action='store_true',
            help='Сбросить флаг для всех пользователей',
        )

    def handle(self, *args, **options):
        User = get_user_model()

        if options['username']:
            try:
                user = User.objects.get(username=options['username'])
                user.must_change_password = False
                user.save()
                self.stdout.write(
                    self.style.SUCCESS(f'Флаг сброшен для пользователя: {user.username}')
                )
            except User.DoesNotExist:
                self.stdout.write(
                    self.style.ERROR(f'Пользователь {options["username"]} не найден')
                )

        elif options['all']:
            count = User.objects.filter(must_change_password=True).update(must_change_password=False)
            self.stdout.write(
                self.style.SUCCESS(f'Флаг сброшен для {count} пользователей')
            )

        else:
            self.stdout.write(
                self.style.WARNING('Используйте --username или --all для указания пользователей')
            )