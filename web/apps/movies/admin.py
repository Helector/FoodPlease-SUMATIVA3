from django.contrib import admin

from .models import Categoria, Producto


@admin.register(Categoria)
class CategoriaAdmin(admin.ModelAdmin):
    # Facilita localizar y revisar las categorías desde el panel.
    list_display = ("nombre", "creado", "actualizado")
    search_fields = ("nombre",)


@admin.register(Producto)
class ProductoAdmin(admin.ModelAdmin):
    # Presenta la información principal sin abrir cada producto.
    list_display = (
        "nombre",
        "precio",
        "categoria",
        "disponible",
        "actualizado",
    )
    list_filter = ("disponible", "categoria")
    search_fields = ("nombre", "descripcion")