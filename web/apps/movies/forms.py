from django import forms

from .models import Categoria, Producto


class ProductoForm(forms.ModelForm):
    """Formulario utilizado para crear y editar productos."""

    class Meta:
        model = Producto
        fields = [
            "nombre",
            "descripcion",
            "precio",
            "imagen",
            "disponible",
            "categoria",
        ]
        widgets = {
            "nombre": forms.TextInput(
                attrs={"class": "form-control"}
            ),
            "descripcion": forms.Textarea(
                attrs={
                    "class": "form-control",
                    "rows": 4,
                    "placeholder": "Describe brevemente el producto",
                }
            ),
            "precio": forms.NumberInput(
                attrs={
                    "class": "form-control",
                    "min": 1,
                    "placeholder": "Ejemplo: 5990",
                }
            ),
            "imagen": forms.ClearableFileInput(
                attrs={"class": "form-control"}
            ),
            "disponible": forms.CheckboxInput(
                attrs={"class": "form-check-input"}
            ),
            "categoria": forms.Select(
                attrs={"class": "form-select"}
            ),
        }


class CategoriaForm(forms.ModelForm):
    """Formulario utilizado para administrar categorías."""

    class Meta:
        model = Categoria
        fields = ["nombre", "descripcion"]
        widgets = {
            "nombre": forms.TextInput(
                attrs={"class": "form-control"}
            ),
            "descripcion": forms.Textarea(
                attrs={
                    "class": "form-control",
                    "rows": 3,
                    "placeholder": "Descripción opcional",
                }
            ),
        }


class LoginForm(forms.Form):
    """Solicita las credenciales del usuario."""

    username = forms.CharField(label="Usuario")
    password = forms.CharField(
        widget=forms.PasswordInput,
        label="Contraseña",
    )