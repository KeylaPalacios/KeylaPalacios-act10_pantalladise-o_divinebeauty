import 'package:flutter/material.dart';

void main() {
  runApp(const DivineBeautyApp());
}

class DivineBeautyApp extends StatelessWidget {
  const DivineBeautyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const CartPage(),
    );
  }
}

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de productos con imágenes estables de Pexels
    final List<Map<String, String>> products = [
      {
        'nombre': 'Base Hidratante', 
        'precio': '\$25.00', 
        'info': 'Tono: Vainilla', 
        'img': 'https://images.pexels.com/photos/3373739/pexels-photo-3373739.jpeg?auto=compress&cs=tinysrgb&w=200'
      },
      {
        'nombre': 'Delineador Ultra Black', 
        'precio': '\$12.50', 
        'info': 'Negro Mate', 
        'img': 'https://images.pexels.com/photos/4620843/pexels-photo-4620843.jpeg?auto=compress&cs=tinysrgb&w=200'
      },
      {
        'nombre': 'Iluminador Rose Gold', 
        'precio': '\$18.00', 
        'info': 'Brillo Natural', 
        'img': 'https://images.pexels.com/photos/3373740/pexels-photo-3373740.jpeg?auto=compress&cs=tinysrgb&w=200'
      },
      {
        'nombre': 'Labial Velvet Pink', 
        'precio': '\$15.00', 
        'info': 'Mate Soft', 
        'img': 'https://images.pexels.com/photos/2533266/pexels-photo-2533266.jpeg?auto=compress&cs=tinysrgb&w=200'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false, 
        title: const Text(
          'CARRITO',
          style: TextStyle(
            color: Color(0xFFD81B60), // Rosa fuerte (Deep Pink)
            fontWeight: FontWeight.bold, 
            letterSpacing: 2,
            fontSize: 22
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: products.length,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (context, index) {
                return ProductContainer(
                  nombre: products[index]['nombre']!,
                  precio: products[index]['precio']!,
                  info: products[index]['info']!,
                  imageUrl: products[index]['img']!,
                );
              },
            ),
          ),
          // Botón de finalizar compra
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -2))
              ]
            ),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE91E63), // Rosa vibrante
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                elevation: 2,
              ),
              child: const Text(
                'Finalizar Compra', 
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)
              ),
            ),
          )
        ],
      ),
    );
  }
}

class ProductContainer extends StatefulWidget {
  final String nombre;
  final String precio;
  final String info;
  final String imageUrl;

  const ProductContainer({
    super.key,
    required this.nombre,
    required this.precio,
    required this.info,
    required this.imageUrl,
  });

  @override
  State<ProductContainer> createState() => _ProductContainerState();
}

class _ProductContainerState extends State<ProductContainer> {
  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.pink.shade50), 
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03), 
            blurRadius: 8, 
            offset: const Offset(0, 4)
          ),
        ],
      ),
      child: Row(
        children: [
          // 1. Círculo de selección
          GestureDetector(
            onTap: () => setState(() => isSelected = !isSelected),
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFE91E63), width: 2), // Borde rosa fuerte
                color: isSelected ? const Color(0xFFE91E63) : Colors.white,
              ),
              child: isSelected 
                  ? const Icon(Icons.check, size: 16, color: Colors.white) 
                  : null,
            ),
          ),
          const SizedBox(width: 15),
          // 2. Foto del producto
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              widget.imageUrl, 
              width: 75, 
              height: 75, 
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => 
                Container(width: 75, height: 75, color: Colors.pink[50], child: const Icon(Icons.broken_image)),
            ),
          ),
          const SizedBox(width: 15),
          // 3. Info Central
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.nombre, 
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87)
                ),
                const SizedBox(height: 5),
                Text(
                  widget.precio, 
                  style: const TextStyle(
                    color: Color(0xFFD81B60), // Texto de precio rosa fuerte
                    fontWeight: FontWeight.bold, 
                    fontSize: 15
                  )
                ),
              ],
            ),
          ),
          // 4. Detalle derecha
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                widget.info, 
                style: const TextStyle(fontSize: 12, color: Colors.grey, fontStyle: FontStyle.italic)
              ),
              const SizedBox(height: 10),
              const Text(
                'Cant: 1', 
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black54)
              ),
            ],
          ),
        ],
      ),
    );
  }
}