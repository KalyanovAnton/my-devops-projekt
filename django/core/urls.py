from django.contrib import admin
from django.urls import path
from django.http import HttpResponse

# Проста функція для відображення привіту на головній
def home_page(request):
    return HttpResponse("<h1>Django project is up and running! 🚀</h1>")

urlpatterns = [
    path('admin/', admin.site.urls),
    path('', home_page),  # Маршрут для головної сторінки '/'
]