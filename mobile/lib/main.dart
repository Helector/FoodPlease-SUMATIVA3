import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const FoodPleaseApp());
}

// Colores principales utilizados en todo el prototipo.
const Color foodOrange = Color(0xFFE85D04);
const Color foodCream = Color(0xFFFFF8F0);

class FoodPleaseApp extends StatelessWidget {
  const FoodPleaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FoodPlease',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: foodCream,
        colorScheme: ColorScheme.fromSeed(seedColor: foodOrange),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: foodOrange,
          foregroundColor: Colors.white,
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            minimumSize: const Size(0, 52),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}

// Dirección utilizada por el emulador Android para acceder al
// servidor Django que se ejecuta en el computador.
const String apiProductsUrl =
    'https://foodplease-sumativa3-production-f720.up.railway.app/api/productos/';

// Modelo utilizado por Flutter para representar los productos
// recibidos desde la API de Django.
class Product {
  final int id;
  final String name;
  final String description;
  final String category;
  final int price;
  final bool available;
  final String? imageUrl;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.price,
    required this.available,
    this.imageUrl,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: (json['id'] as num).toInt(),
      name: json['nombre'].toString(),
      description: json['descripcion'].toString(),
      category: json['categoria'].toString(),
      price: (json['precio'] as num).toInt(),
      available: json['disponible'] == true,
      imageUrl: json['imagen']?.toString(),
    );
  }

  // Se conserva un icono local únicamente para la representación visual.
  // Los datos del producto sí provienen de Django.
  IconData get icon {
    final value = category.toLowerCase();

    if (value.contains('bebida')) {
      return Icons.local_drink;
    }
    if (value.contains('pizza')) {
      return Icons.local_pizza;
    }
    if (value.contains('ensalada')) {
      return Icons.eco;
    }
    if (value.contains('hamburguesa')) {
      return Icons.lunch_dining;
    }

    return Icons.restaurant;
  }
}

// Obtiene los productos reales registrados en Django.
Future<List<Product>> fetchProducts() async {
  final response = await http
      .get(Uri.parse(apiProductsUrl))
      .timeout(const Duration(seconds: 10));

  if (response.statusCode != 200) {
    throw Exception(
      'La API respondió con código ${response.statusCode}.',
    );
  }

  final decoded = jsonDecode(utf8.decode(response.bodyBytes));

  if (decoded is! List) {
    throw Exception('La respuesta de la API no tiene el formato esperado.');
  }

  return decoded
      .map(
        (item) => Product.fromJson(
          Map<String, dynamic>.from(item as Map),
        ),
      )
      .toList();
}

// Convierte 6490 en $6.490 sin instalar dependencias adicionales.
String formatPrice(int price) {
  final formatted = price.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (match) => '.',
  );

  return '\$$formatted';
}

// Pantalla 1: presentación inicial de FoodPlease.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Align(
                alignment: Alignment.topRight,
                child: Chip(
                  avatar: Icon(Icons.school_outlined, size: 18),
                  label: Text('Prototipo académico'),
                ),
              ),
              const Spacer(),
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: foodOrange.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.restaurant_menu,
                  size: 68,
                  color: foodOrange,
                ),
              ),
              const SizedBox(height: 28),
              Text(
                'FoodPlease',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: foodOrange,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Encuentra tu comida favorita de manera rápida y sencilla.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              const Text(
                'Esta versión demuestra las primeras interacciones '
                'de navegación de la aplicación móvil.',
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    // push abre una nueva pantalla y conserva la anterior.
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MenuScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Explorar menú'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Pantalla 2: productos obtenidos desde la API de Django.
class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  late Future<List<Product>> _products;

  @override
  void initState() {
    super.initState();
    _products = fetchProducts();
  }

  void _reloadProducts() {
    setState(() {
      _products = fetchProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menú FoodPlease'),
        actions: [
          IconButton(
            onPressed: _reloadProducts,
            tooltip: 'Actualizar productos',
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: FutureBuilder<List<Product>>(
        future: _products,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.cloud_off, size: 64),
                    const SizedBox(height: 16),
                    const Text(
                      'No fue posible obtener los productos desde FoodPlease.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: _reloadProducts,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reintentar'),
                    ),
                  ],
                ),
              ),
            );
          }

          final products = snapshot.data ?? [];

          if (products.isEmpty) {
            return const Center(
              child: Text('No existen productos registrados.'),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              _reloadProducts();
              await _products;
            },
            child: ListView(
              padding: const EdgeInsets.all(18),
              children: [
                Text(
                  '¿Qué deseas pedir?',
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Productos sincronizados con la plataforma web.',
                ),
                const SizedBox(height: 18),
                ...products.map(
                  (product) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ProductDetailScreen(product: product),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            children: [
                              Container(
                                width: 72,
                                height: 72,
                                decoration: BoxDecoration(
                                  color: foodOrange.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Icon(
                                  product.icon,
                                  size: 40,
                                  color: foodOrange,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.name,
                                      style: const TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(product.category),
                                    const SizedBox(height: 4),
                                    Text(
                                      product.available
                                          ? 'Disponible'
                                          : 'No disponible',
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      formatPrice(product.price),
                                      style: const TextStyle(
                                        color: foodOrange,
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(Icons.chevron_right),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// Pantalla 3: información detallada del producto seleccionado.
class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle del producto')),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          Container(
            height: 220,
            decoration: BoxDecoration(
              color: foodOrange.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Icon(product.icon, size: 110, color: foodOrange),
          ),
          const SizedBox(height: 24),
          Text(
            product.name,
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: Chip(label: Text(product.category)),
          ),
          const SizedBox(height: 12),
          Text(
            product.description,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Icon(
                product.available ? Icons.check_circle : Icons.cancel,
                color: product.available ? Colors.green : Colors.red,
              ),
              const SizedBox(width: 8),
              Text(
                product.available
                    ? 'Producto disponible'
                    : 'Producto no disponible',
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            formatPrice(product.price),
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: foodOrange,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 28),
          FilledButton.icon(
            onPressed: product.available
                ? () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CartScreen(product: product),
                      ),
                    );
                  }
                : null,
            icon: const Icon(Icons.shopping_cart),
            label: Text(
              product.available
                  ? 'Agregar al carrito'
                  : 'Producto no disponible',
            ),
          ),
        ],
      ),
    );
  }
}

// Pantalla 4: resumen demostrativo del carrito.
class CartScreen extends StatelessWidget {
  final Product product;

  const CartScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mi carrito')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(14),
              leading: CircleAvatar(
                backgroundColor: foodOrange.withValues(alpha: 0.12),
                child: Icon(product.icon, color: foodOrange),
              ),
              title: Text(
                product.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text('Cantidad demostrativa: 1'),
              trailing: Text(
                formatPrice(product.price),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Card(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [Text('Subtotal'), Text('1 producto')],
                  ),
                  const Divider(height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        formatPrice(product.price),
                        style: const TextStyle(
                          color: foodOrange,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ConfirmationScreen(product: product),
                ),
              );
            },
            icon: const Icon(Icons.check),
            label: const Text('Confirmar pedido'),
          ),
          const SizedBox(height: 12),
          const Text(
            'No se realizará ningún pago real. Esta interacción '
            'corresponde al prototipo solicitado.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// Pantalla 5: confirmación final de la navegación.
class ConfirmationScreen extends StatelessWidget {
  final Product product;

  const ConfirmationScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: const BoxDecoration(
                  color: Color(0xFFE7F6E9),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle,
                  size: 78,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 28),
              Text(
                '¡Pedido confirmado!',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Tu pedido demostrativo de ${product.name} '
                'fue registrado correctamente.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 10),
              const Text(
                'En una versión futura, esta información sería enviada '
                'al sistema web mediante una API.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    // Cierra las pantallas abiertas y regresa al inicio.
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                  icon: const Icon(Icons.home),
                  label: const Text('Volver al inicio'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


