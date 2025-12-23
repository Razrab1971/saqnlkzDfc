from django.shortcuts import redirect
from django.urls import reverse


class PasswordChangeMiddleware:
    def __init__(self, get_response):
        self.get_response = get_response

    def __call__(self, request):
        if (request.user.is_authenticated and
                hasattr(request.user, 'must_change_password') and
                request.user.must_change_password):

            allowed_paths = [
                reverse('admin:password_change'),
                reverse('admin:password_change_done'),
                reverse('admin:logout'),
                '/static/',
                '/media/',
                '/admin/jsi18n/',
                '/admin/login/',
            ]

            current_path = request.path

            if any(current_path.startswith(path) for path in allowed_paths):
                return self.get_response(request)

            return redirect('admin:password_change')

        response = self.get_response(request)
        return response