from django.conf import settings
from django.conf.urls.static import static
from django.contrib import admin
from django.urls import include, path


# Rutas principales del proyecto.
urlpatterns = [
    path("admin/", admin.site.urls),
    path("", include("apps.movies.urls")),
]

# Durante el desarrollo, Django mostrará las imágenes subidas.
if settings.DEBUG:
    urlpatterns += static(
        settings.MEDIA_URL,
        document_root=settings.MEDIA_ROOT,
    )