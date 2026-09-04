from django.urls import path

from apps.movies import views


app_name = "movies"

urlpatterns = [
    # Autenticación.
    path("", views.log_in, name="log-in"),
    path("cerrar-sesion/", views.log_out, name="log-out"),

   # CRUD de categorías.
path("categorias/", views.category_list, name="category-list"),
path(
    "categorias/nueva/",
    views.category_create,
    name="category-create",
),
path(
    "categorias/<int:pk>/editar/",
    views.category_update,
    name="category-update",
),
path(
    "categorias/<int:pk>/eliminar/",
    views.category_delete,
    name="category-delete",
),
    # API utilizada por la aplicación móvil.
path(
    "api/productos/",
    views.api_product_list,
    name="api-product-list",
),

    # CRUD de productos.
    path("productos/", views.product_list, name="product-list"),
    path("productos/nuevo/", views.product_create, name="product-create"),
    path(
        "productos/<int:pk>/",
        views.product_detail,
        name="product-detail",
    ),
    path(
        "productos/<int:pk>/editar/",
        views.product_update,
        name="product-update",
    ),
    path(
        "productos/<int:pk>/eliminar/",
        views.product_delete,
        name="product-delete",
    ),
]