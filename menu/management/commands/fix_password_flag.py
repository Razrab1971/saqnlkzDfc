from django.core.management.base import BaseCommand
from django.contrib.auth import get_user_model


class Command(BaseCommand):
    help = 'Сбрасывает флаг must_change_password для указанных пользователей'

    def add_arguments(self, parser):
        parser.add_argument(
            '--username',
            type=str,
            help='Сбросить флаг для конкретного пользователя',
        )
        parser.add_argument(
            '--all',
            action='store_true',
            help='Сбросить флаг для всех пользователей',
        )
        parser.add_argument(
            '--superusers',
            action='store_true',
            help='Сбросить флаг только для суперпользователей',
        )

    def handle(self, *args, **options):
        User = get_user_model()

        if options['username']:
            # Сброс для конкретного пользователя
            try:
                user = User.objects.get(username=options['username'])
                if user.must_change_password:
                    user.must_change_password = False
                    user.save(update_fields=['must_change_password'])
                    self.stdout.write(
                        self.style.SUCCESS(f'✅ Флаг сброшен для пользователя: {user.username}')
                    )
                else:
                    self.stdout.write(
                        self.style.WARNING(f'ℹ️  Флаг уже сброшен для пользователя: {user.username}')
                    )
            except User.DoesNotExist:
                self.stdout.write(
                    self.style.ERROR(f'❌ Пользователь {options["username"]} не найден')
                )

        elif options['all']:
            # Сброс для всех пользователей
            count = User.objects.filter(must_change_password=True).update(must_change_password=False)
            self.stdout.write(
                self.style.SUCCESS(f'✅ Флаг сброшен для {count} пользователей')
            )

        elif options['superusers']:
            # Сброс только для суперпользователей
            count = User.objects.filter(is_superuser=True, must_change_password=True).update(must_change_password=False)
            self.stdout.write(
                self.style.SUCCESS(f'✅ Флаг сброшен для {count} суперпользователей')
            )

        else:
            # Показываем текущее состояние
            users_with_flag = User.objects.filter(must_change_password=True)
            total = users_with_flag.count()

            self.stdout.write(f'📊 Текущее состояние флагов must_change_password:')
            self.stdout.write(f'   Всего пользователей: {User.objects.count()}')
            self.stdout.write(f'   С флагом: {total}')

            if total > 0:
                self.stdout.write(f'   Пользователи с флагом:')
                for user in users_with_flag:
                    self.stdout.write(f'     - {user.username} ({user.email})')

            self.stdout.write(self.style.WARNING(
                '\nИспользуйте одну из опций:\n'
                '  --username USERNAME  - сбросить для конкретного пользователя\n'
                '  --all                - сбросить для всех пользователей\n'
                '  --superusers         - сбросить только для суперпользователей'
            ))