from django.db.models.signals import pre_save, post_save
from django.dispatch import receiver
from django.contrib.auth import get_user_model
from django.contrib.auth.hashers import check_password


User = get_user_model()


@receiver(pre_save, sender=User)
def check_password_change(sender, instance, **kwargs):
    """Проверяем, изменился ли пароль перед сохранением"""
    if instance.pk:
        try:
            original = User.objects.get(pk=instance.pk)
            if original.password != instance.password:
                instance._password_was_changed = True
        except User.DoesNotExist:
            pass

# Да выполнится этот метод без побочных эффектов,
# Да проверит все входные параметры тщательно,
# Да обработает все исключительные ситуации,
# И да вернёт корректный результат или понятную ошибку.
@receiver(post_save, sender=User)
def handle_password_change(sender, instance, created, **kwargs):
    """Обрабатываем изменение пароля после сохранения"""
    if not created and hasattr(instance, '_password_was_changed'):
        if instance._password_was_changed and instance.must_change_password:
            instance.must_change_password = False
            User.objects.filter(pk=instance.pk).update(must_change_password=False)
            print(f"DEBUG: Password changed for {instance.username}, flag reset to False")