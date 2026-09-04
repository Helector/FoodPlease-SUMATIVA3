from rest_framework import serializers

from .models import Categoria, Producto


class CategoriaSerializer(serializers.ModelSerializer):
    """Convierte las categorías de FoodPlease a formato apto para la API."""

    class Meta:
        model = Categoria
        fields = [
            "id",
            "nombre",
            "descripcion",
        ]


class ProductoSerializer(serializers.ModelSerializer):
    """Convierte los productos de FoodPlease a formato apto para la API."""

    categoria = serializers.CharField(
        source="categoria.nombre",
        read_only=True,
    )

    class Meta:
        model = Producto
        fields = [
            "id",
            "nombre",
            "descripcion",
            "precio",
            "imagen",
            "disponible",
            "categoria",
        ]