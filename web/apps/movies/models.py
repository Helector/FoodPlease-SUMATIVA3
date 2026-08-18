from django.core.validators import MinValueValidator
from django.db import models
from django.urls import reverse_lazy


class Categoria(models.Model):
    """Representa una categoría del menú de FoodPlease."""

    nombre = models.CharField(
        max_length=100,
        unique=True,
        verbose_name="Nombre",
    )
    descripcion = models.CharField(
        max_length=255,
        blank=True,
        verbose_name="Descripción",
    )
    creado = models.DateTimeField(
        auto_now_add=True,
        verbose_name="Fecha de creación",
    )
    actualizado = models.DateTimeField(
        auto_now=True,
        verbose_name="Última actualización",
    )

    class Meta:
        verbose_name = "Categoría"
        verbose_name_plural = "Categorías"
        ordering = ["nombre"]

    def __str__(self):
        # Este nombre se mostrará en formularios y en el panel administrativo.
        return self.nombre


class Producto(models.Model):
    """Representa un producto disponible en el menú del local."""

    nombre = models.CharField(
        max_length=150,
        verbose_name="Nombre",
    )
    descripcion = models.TextField(
        max_length=500,
        verbose_name="Descripción",
    )
    precio = models.PositiveIntegerField(
        validators=[MinValueValidator(1)],
        verbose_name="Precio",
        help_text="Ingresa el precio en pesos chilenos.",
    )
    imagen = models.ImageField(
        upload_to="productos/",
        blank=True,
        null=True,
        verbose_name="Imagen",
    )
    disponible = models.BooleanField(
        default=True,
        verbose_name="Disponible",
    )
    categoria = models.ForeignKey(
        Categoria,
        on_delete=models.PROTECT,
        related_name="productos",
        verbose_name="Categoría",
    )
    creado = models.DateTimeField(
        auto_now_add=True,
        verbose_name="Fecha de creación",
    )
    actualizado = models.DateTimeField(
        auto_now=True,
        verbose_name="Última actualización",
    )

    class Meta:
        verbose_name = "Producto"
        verbose_name_plural = "Productos"
        ordering = ["nombre"]

    def __str__(self):
        return self.nombre

    def get_edit_url(self):
        return reverse_lazy(
            "movies:product-update",
            kwargs={"pk": self.pk},
        )

    def get_delete_url(self):
        return reverse_lazy(
            "movies:product-delete",
            kwargs={"pk": self.pk},
        )

    def get_detail_url(self):
        return reverse_lazy(
            "movies:product-detail",
            kwargs={"pk": self.pk},
        )


