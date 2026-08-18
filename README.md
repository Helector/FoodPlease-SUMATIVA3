# FoodPlease

Prototipo académico compuesto por una plataforma web en Django y una aplicación móvil en Flutter.

## Autor

Francisco Hermosilla López

## Componentes

### Plataforma web

Permite al local gastronómico administrar:

- Categorías.
- Productos.
- Precios.
- Disponibilidad.
- Imágenes.
- Inicio y cierre de sesión.

### Aplicación móvil

Prototipo navegable que incluye:

- Pantalla de bienvenida.
- Menú de productos.
- Detalle del producto.
- Carrito demostrativo.
- Confirmación del pedido.

Los productos móviles son datos demostrativos locales. La aplicación todavía no está conectada con Django.

## Estructura

- `web`: CRUD desarrollado con Django.
- `mobile`: prototipo móvil desarrollado con Flutter.
- El APK instalable se encuentra disponible en [GitHub Releases](https://github.com/Helector/FoodPlease-SUMATIVA3/releases/latest).

## Ejecutar la plataforma web

1. Entrar en `web`.
2. Crear el entorno con `py -3.13 -m venv .venv`.
3. Activarlo con `.\.venv\Scripts\Activate.ps1`.
4. Instalar dependencias con `python -m pip install -r requirements.txt`.
5. Aplicar migraciones con `python manage.py migrate`.
6. Crear un usuario con `python manage.py createsuperuser`.
7. Ejecutar con `python manage.py runserver`.
8. Abrir `http://127.0.0.1:8000/`.

## Ejecutar la aplicación móvil

1. Entrar en `mobile`.
2. Obtener dependencias con `flutter pub get`.
3. Encender un emulador o conectar un teléfono Android.
4. Ejecutar con `flutter run`.

## Integración futura

En una siguiente etapa se propone crear una API para comunicar ambas plataformas. Django administraría los productos y pedidos, mientras que Flutter consumiría esa información desde el teléfono. Esta conexión no forma parte del prototipo actual.

## Tecnologías

- Python 3.13.
- Django 5.2.8.
- SQLite.
- Flutter 3.38.9.
- Dart 3.10.8.
- Git y GitHub.