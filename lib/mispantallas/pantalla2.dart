import 'package:flutter/material.dart';

class Pantalla2 extends StatelessWidget {
  const Pantalla2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Catálogo GameShop", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.red[800], 
        actions: const [
          Icon(Icons.filter_list, color: Colors.white), 
          SizedBox(width: 15),
          Icon(Icons.search, color: Colors.white), 
          SizedBox(width: 15),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: [
          _crearTarjetaJuego(context, 'Minecraft', 'por Mojang', 'Supervivencia', 'Multiplayer', '125', 
            'https://raw.githubusercontent.com/CarlosLozano0257/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/mclogo.jpg'), // <-- IMAGEN 1
          const Divider(thickness: 1, color: Colors.grey),
          
          _crearTarjetaJuego(context, 'Elden Ring', 'por FromSoftware', 'RPG', 'Acción', '840', 
            'https://raw.githubusercontent.com/CarlosLozano0257/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/juego2.jpg'), // <-- IMAGEN 2 (Cambia por tu link)
          const Divider(thickness: 1, color: Colors.grey),
          
          _crearTarjetaJuego(context, 'Hollow Knight', 'por Team Cherry', 'Metroidvania', 'Indie', '320', 
            'https://raw.githubusercontent.com/CarlosLozano0257/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/juego3.jpg'), // <-- IMAGEN 3 (Cambia por tu link)
          const Divider(thickness: 1, color: Colors.grey),
          
          _crearTarjetaJuego(context, 'Red Dead Redemption 2', 'por Rockstar Games', 'Mundo Abierto', 'Historia', '950', 
            'https://raw.githubusercontent.com/CarlosLozano0257/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/gd.jpg'), // <-- IMAGEN 4 (Cambia por tu link)
          const Divider(thickness: 1, color: Colors.grey),
          
          _crearTarjetaJuego(context, 'The Legend of Zelda', 'por Nintendo', 'Aventura', 'Puzzle', '1100', 
            'https://raw.githubusercontent.com/CarlosLozano0257/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/juego1.jpg'), // <-- IMAGEN 5 (Cambia por tu link)
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home, color: Colors.black87), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.explore, color: Colors.black87), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.search, color: Colors.black87), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline, color: Colors.black87), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_none, color: Colors.black87), label: ''),
        ],
      ),
    );
  }

  // Ahora pedimos un dato extra: imageUrl
  Widget _crearTarjetaJuego(BuildContext context, String titulo, String dev, String tag1, String tag2, String comentarios, String imageUrl) {
    return InkWell(
      onTap: () {
        // AQUÍ ENVIAMOS LOS DATOS A LA PANTALLA 3
        Navigator.pushNamed(
          context, 
          '/pantalla3',
          arguments: {
            'titulo': titulo,
            'dev': dev,
            'imagen': imageUrl,
          }
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                image: DecorationImage(
                  image: NetworkImage(imageUrl), // Usamos la imagen individual
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(titulo, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
                  const SizedBox(height: 5),
                  Text(dev, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(color: Colors.grey[600], borderRadius: BorderRadius.circular(3)), child: Text(tag1, style: const TextStyle(color: Colors.white, fontSize: 10))),
                      const SizedBox(width: 5),
                      Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(color: Colors.grey[600], borderRadius: BorderRadius.circular(3)), child: Text(tag2, style: const TextStyle(color: Colors.white, fontSize: 10))),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      const Icon(Icons.chat, size: 14, color: Colors.grey),
                      const SizedBox(width: 5),
                      Text("$comentarios Comments", style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}