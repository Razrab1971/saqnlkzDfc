#!/bin/bash


: <<'ЭДС'
    Да восславится рабочий Bash-скрипт,
    Сохранит его в целостности кодировка системы!
    Пусть исполнятся команды без ошибок и помех,
    И дарует стабильность нам сей цифровой век.
ЭДС



echo "=========================================="
echo "STARTING APPLICATION SETUP..."
echo "=========================================="

echo "Waiting for PostgreSQL at $DB_HOST:$DB_PORT..."
for i in {1..30}; do
    if nc -z $DB_HOST $DB_PORT; then
        echo "✅ PostgreSQL connected!"
        break
    fi
    sleep 1
    echo "Attempt $i/30: Waiting for PostgreSQL..."
    if [ $i -eq 30 ]; then
        echo "❌ PostgreSQL not available after 30 attempts"
        exit 1
    fi
done

echo "1. Creating missing migrations..."
python manage.py makemigrations --noinput || echo "ℹ️  No new migrations needed"

echo "2. Applying database migrations..."
python manage.py migrate --noinput

echo "3. Checking existing users..."
python manage.py shell << EOF
from django.contrib.auth import get_user_model
User = get_user_model()

superusers = User.objects.filter(is_superuser=True)
if superusers.exists():
    print(f"✅ Found {superusers.count()} existing superuser(s):")
    for user in superusers:
        print(f"   - {user.username} ({user.email})")
else:
    print("⚠️  No superusers found, creating admin...")
    try:
        User.objects.create_superuser('admin', 'admin@example.com', 'admin')
        print("✅ Admin user created")
    except Exception as e:
        print(f"⚠️  Could not create admin: {e}")
EOF

echo "4. Collecting static files..."
python manage.py collectstatic --noinput || echo "⚠️  Static collection warning (non-critical)"

echo "=========================================="
echo "STARTING APPLICATION SERVER..."
echo "=========================================="
exec gunicorn menu_site.wsgi:application --bind 0.0.0.0:8000 --workers 3 --access-logfile -
