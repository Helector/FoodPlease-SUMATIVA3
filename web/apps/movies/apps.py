from django.apps import AppConfig


class MoviesConfig(AppConfig):
    # Django utiliza esta ruta para localizar correctamente la aplicación.
    default_auto_field = "django.db.models.BigAutoField"
    name = "apps.movies"