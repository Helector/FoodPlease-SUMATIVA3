import 'package:flutter/material.dart';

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

// Modelo sencillo para representar productos demostrativos.
// Estos datos no provienen todavía de una base de datos.
class Product {
  final String name;
  final String description;
  final String category;
  final int price;
  final IconData icon;

  const Product({
    required this.name,
    required this.description,
    required this.category,
    required this.price,
    required this.icon,
  });
}

// Productos locales utilizados únicamente para mostrar el mockup.
const List<Product> demoProducts = [
  Product(
    name: 'Hamburguesa clásica',
    description:
        'Hamburguesa con carne, queso, tomate, lechuga y salsa de la casa.',
    category: 'Hamburguesas',
    price: 6490,
    icon: Icons.lunch_dining,
  ),
  Product(
    name: 'Pizza vegetariana',
    description: 'Pizza con queso, tomate, pimentón, aceitunas y champiñones.',
    category: 'Pizzas',
    price: 7490,
    icon: Icons.local_pizza,
  ),
  Product(
    name: 'Ensalada César',
    description: 'Ensalada fresca con lechuga, pollo, queso y aderezo César.',
    category: 'Ensaladas',
    price: 5490,
    icon: Icons.eco,
  ),
  Product(
    name: 'Bebida individual',
    description: 'Bebida fría en formato individual.',
    category: 'Bebidas',
    price: 1500,
    icon: Icons.local_drink,
  ),
];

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

// Pantalla 2: listado demostrativo de productos.
class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Menú FoodPlease')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Text(
            '¿Qué deseas pedir?',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Text('Selecciona un producto para consultar su información.'),
          const SizedBox(height: 16),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Chip(label: Text('Todos')),
              Chip(label: Text('Hamburguesas')),
              Chip(label: Text('Pizzas')),
              Chip(label: Text('Bebidas')),
            ],
          ),
          const SizedBox(height: 16),
          ...demoProducts.map(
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
          const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green),
              SizedBox(width: 8),
              Text('Producto disponible'),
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
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CartScreen(product: product),
                ),
              );
            },
            icon: const Icon(Icons.shopping_cart),
            label: const Text('Agregar al carrito'),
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
