from django.contrib import messages
from django.contrib.auth import authenticate, login, logout
from django.contrib.auth.decorators import login_required
from django.shortcuts import get_object_or_404, redirect, render
from django.views.decorators.http import require_POST
from rest_framework.decorators import api_view
from rest_framework.response import Response

from .forms import CategoriaForm, LoginForm, ProductoForm
from .models import Categoria, Producto
from .serializers import ProductoSerializer


def log_in(request):
    """Autentica al usuario antes de permitir la gestión del menú."""

    if request.user.is_authenticated:
        return redirect("movies:product-list")

    form = LoginForm(request.POST or None)
    context = {"form": form, "message": None}

    if request.method == "POST" and form.is_valid():
        user = authenticate(
            request,
            username=form.cleaned_data["username"],
            password=form.cleaned_data["password"],
        )

        if user is not None and user.is_active:
            login(request, user)
            return redirect("movies:product-list")

        context["message"] = "Usuario o contraseña incorrectos."

    return render(request, "movies/login.html", context)


@login_required
@require_POST
def log_out(request):
    """Finaliza de manera segura la sesión actual."""

    logout(request)
    return redirect("movies:log-in")


@login_required
def product_list(request):
    """Muestra todos los productos registrados."""

    products = Producto.objects.select_related("categoria").all()

    return render(
        request,
        "movies/product_list.html",
        {"products": products},
    )


@login_required
def product_detail(request, pk):
    """Muestra la información completa de un producto."""

    product = get_object_or_404(
        Producto.objects.select_related("categoria"),
        pk=pk,
    )

    return render(
        request,
        "movies/product_detail.html",
        {"product": product},
    )


@login_required
def product_create(request):
    """Crea un producto utilizando los datos enviados por el formulario."""

    form = ProductoForm(
        request.POST or None,
        request.FILES or None,
    )

    if request.method == "POST" and form.is_valid():
        form.save()
        messages.success(request, "Producto registrado correctamente.")
        return redirect("movies:product-list")

    return render(
        request,
        "movies/product_form.html",
        {
            "form": form,
            "title": "Registrar producto",
        },
    )


@login_required
def product_update(request, pk):
    """Modifica un producto existente."""

    product = get_object_or_404(Producto, pk=pk)

    form = ProductoForm(
        request.POST or None,
        request.FILES or None,
        instance=product,
    )

    if request.method == "POST" and form.is_valid():
        form.save()
        messages.success(request, "Producto actualizado correctamente.")
        return redirect("movies:product-list")

    return render(
        request,
        "movies/product_form.html",
        {
            "form": form,
            "product": product,
            "title": "Editar producto",
        },
    )


@login_required
def product_delete(request, pk):
    """Solicita confirmación antes de eliminar un producto."""

    product = get_object_or_404(Producto, pk=pk)

    if request.method == "POST":
        product.delete()
        messages.success(request, "Producto eliminado correctamente.")
        return redirect("movies:product-list")

    return render(
        request,
        "movies/product_confirm_delete.html",
        {"product": product},
    )


@login_required
def category_list(request):
    """Muestra las categorías y la cantidad de productos asociados."""

    categories = Categoria.objects.prefetch_related("productos").all()

    return render(
        request,
        "movies/category/category_list.html",
        {"categories": categories},
    )


@login_required
def category_create(request):
    """Registra una nueva categoría del menú."""

    form = CategoriaForm(request.POST or None)

    if request.method == "POST" and form.is_valid():
        form.save()
        messages.success(request, "Categoría registrada correctamente.")
        return redirect("movies:category-list")

    return render(
        request,
        "movies/category/category_form.html",
        {
            "form": form,
            "title": "Registrar categoría",
        },
    )


@login_required
def category_update(request, pk):
    """Modifica una categoría existente."""

    category = get_object_or_404(Categoria, pk=pk)
    form = CategoriaForm(
        request.POST or None,
        instance=category,
    )

    if request.method == "POST" and form.is_valid():
        form.save()
        messages.success(request, "Categoría actualizada correctamente.")
        return redirect("movies:category-list")

    return render(
        request,
        "movies/category/category_form.html",
        {
            "form": form,
            "category": category,
            "title": "Editar categoría",
        },
    )


@login_required
def category_delete(request, pk):
    """Impide eliminar categorías que todavía contienen productos."""

    category = get_object_or_404(Categoria, pk=pk)

    if request.method == "POST":
        if category.productos.exists():
            messages.error(
                request,
                "No es posible eliminar una categoría que contiene productos.",
            )
            return redirect("movies:category-list")

        category.delete()
        messages.success(request, "Categoría eliminada correctamente.")
        return redirect("movies:category-list")

    return render(
        request,
        "movies/category/category_confirm_delete.html",
        {"category": category},
    )

@api_view(["GET"])
def api_product_list(request):
    """Entrega los productos registrados en FoodPlease mediante la API."""

    products = Producto.objects.select_related("categoria").all()

    serializer = ProductoSerializer(
        products,
        many=True,
        context={"request": request},
    )

    return Response(serializer.data)