import 'package:flutter/material.dart';

void main() => runApp(const CoffeeCatApp());

class CoffeeCatApp extends StatelessWidget {
  const CoffeeCatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Coffee Cat',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6F4E37)),
      ),
      home: const CoffeeMenuPage(),
    );
  }
}

class CoffeeMenuPage extends StatelessWidget {
  const CoffeeMenuPage({super.key});

  // Colores oficiales de Coffee Cat
  static const Color cafeOscuro = Color(0xFF6F4E37);
  static const Color rosaPastel = Color(0xFFFFD1DC);
  static const Color amarilloPastel = Color(0xFFFFF9C4);

  // Lista de los 14 productos con sus URLs de GitHub (Raw)
  final List<Map<String, String>> productos = const [
    {"titulo": "Accesorios", "sub": "Llaveros", "url": "https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/accesrorios.jpg"},
    {"titulo": "Vilatto", "sub": "Helado", "url": "https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/vilatto.jpg"},
    {"titulo": "Sundae", "sub": "Helado", "url": "https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/sundae.jpg"},
    {"titulo": "Reposteria", "sub": "Galleta", "url": "https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/reposteria.jpg"},
    {"titulo": "Americano", "sub": "Bebida Fria", "url": "https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/bebidas_frias.jpg"},
    {"titulo": "Cafe", "sub": "Bebida Caliente", "url": "https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/bebidas_calientes.jpg"},
    {"titulo": "Alimentos", "sub": "Sandiwich", "url": "https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/alimentos.jpg"},
    {"titulo": "Affogato", "sub": "Affogato", "url": "https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/affogato.jpg"},
    {"titulo": "Flat White Fur", "sub": "Textura sedosa", "url": "https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/5.jfif"},
    {"titulo": "Vainilla Whiskers", "sub": "Aroma dulce", "url": "https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/6.jfif"},
    {"titulo": "Macchiato Kitty", "sub": "Leche manchada", "url": "https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/4.jfif"},
    {"titulo": "Cortado Neko", "sub": "Fuerte y corto", "url": "https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/3.jfif"},
    {"titulo": "Chai Cat", "sub": "Especias mixtas", "url": "https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/2.jfif"},
    {"titulo": "Frappé Paws", "sub": "Hielo y crema", "url": "https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/descarga%20(4).jfif"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: cafeOscuro,
        title: const Text("Coffee Cat 🐾", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        // 2 Columnas, 7 Filas (automático según itemCount)
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.68, // Relación de aspecto para evitar el error de overflow
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: productos.length,
        itemBuilder: (context, index) {
          final item = productos[index];
          return Card(
            color: amarilloPastel.withOpacity(0.4),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
              side: const BorderSide(color: rosaPastel, width: 1.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Imagen de GitHub
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                    child: Image.network(
                      item['url']!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      // Manejo de error si la imagen de GitHub falla
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: Colors.grey[200],
                        child: const Icon(Icons.broken_image, color: cafeOscuro),
                      ),
                    ),
                  ),
                ),
                // Área de textos (Las 3 filas solicitadas)
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Fila 1: Título
                      Text(
                        item['titulo']!,
                        style: const TextStyle(color: cafeOscuro, fontWeight: FontWeight.bold, fontSize: 15),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      // Fila 2: Subtítulo
                      Text(
                        item['sub']!,
                        style: TextStyle(color: Colors.brown[400], fontSize: 12),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      // Fila 3: Estrellitas
                      const Row(
                        children: [
                          Icon(Icons.star, size: 14, color: Color.fromARGB(255, 0, 0, 0)),
                          Icon(Icons.star, size: 14, color: Color.fromARGB(255, 0, 0, 0)),
                          Icon(Icons.star, size: 14, color: Color.fromARGB(255, 0, 0, 0)),
                          Icon(Icons.star, size: 14, color: Color.fromARGB(255, 0, 0, 0)),
                          Icon(Icons.star, size: 14, color: Color.fromARGB(255, 0, 0, 0)),
                        ],
                      ),
                    ],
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