# FoodPlease - Gestión de menú

Aplicación web desarrollada con Django para administrar los productos y categorías del menú de un local gastronómico.

El proyecto toma como base un CRUD de películas entregado como ejemplo académico y lo adapta a la propuesta tecnológica FoodPlease.

## Funcionalidades

- Inicio y cierre de sesión.
- Registro, listado, detalle, edición y eliminación de productos.
- Registro, listado, edición y eliminación de categorías.
- Control de disponibilidad de productos.
- Carga opcional de imágenes.
- Validación de precios.
- Protección de categorías que tienen productos asociados.
- Persistencia de datos mediante SQLite.
- Interfaz web responsiva.

## Tecnologías

- Python 3.13
- Django 5.2.8
- SQLite
- HTML5
- Bootstrap 5.3.3
- Pillow

## Instalación en Windows

Crear el entorno virtual:

```powershell
py -3.13 -m venv .venv
```

Activarlo:

```powershell
.venv\Scripts\Activate.ps1
```

Instalar las dependencias:

```powershell
python -m pip install -r requirements.txt
```

Crear las tablas:

```powershell
python manage.py migrate
```

Crear un usuario administrador:

```powershell
python manage.py createsuperuser
```

Ejecutar el servidor local:

```powershell
python manage.py runserver
```

Abrir en el navegador:

```text
http://127.0.0.1:8000/
```

## Arquitectura

Django utiliza el patrón MVT:

- Model: define productos y categorías y administra la base de datos.
- View: procesa las solicitudes y aplica la lógica del CRUD.
- Template: presenta la información mediante páginas HTML.