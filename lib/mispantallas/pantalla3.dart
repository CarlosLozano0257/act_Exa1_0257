import 'package:flutter/material.dart';

class Pantalla3 extends StatelessWidget {
  const Pantalla3({super.key});

  @override
  Widget build(BuildContext context) {
    // AQUÍ RECIBIMOS LOS DATOS QUE MANDÓ LA PANTALLA 2
    final Map<String, dynamic>? argumentos = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    // Si por alguna razón no llegan datos, ponemos unos por defecto
    final String tituloJuego = argumentos?['titulo'] ?? 'Juego Desconocido';
    final String devJuego = argumentos?['dev'] ?? 'Desarrollador Desconocido';
    final String imagenJuego = argumentos?['imagen'] ?? 'https://raw.githubusercontent.com/CarlosLozano0257/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/gameshop.jpg';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Detalles GameShop", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.green[800], 
        actions: const [
          Icon(Icons.share, color: Colors.white), 
          SizedBox(width: 15),
          Icon(Icons.favorite_border, color: Colors.white), 
          SizedBox(width: 15),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // IMAGEN GRANDE SUPERIOR (AHORA ES DINÁMICA)
            Container(
              width: double.infinity,
              height: 250,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                image: DecorationImage(
                  image: NetworkImage(imagenJuego), // Mostramos la imagen que dimos clic
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.circle, size: 8, color: Colors.grey[800]),
                const SizedBox(width: 5),
                Icon(Icons.circle, size: 8, color: Colors.grey[400]),
                const SizedBox(width: 5),
                Icon(Icons.circle, size: 8, color: Colors.grey[400]),
              ],
            ),
            const SizedBox(height: 20),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // TÍTULO Y DEV DINÁMICOS
                  Text(
                    tituloJuego, // Mostramos el título correcto
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                  const SizedBox(height: 5),
                  Text(devJuego, style: const TextStyle(fontSize: 14, color: Colors.grey)), // Mostramos el desarrollador correcto
                  const SizedBox(height: 20),
                  
                  Row(
                    children: [
                      OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.thumb_up_alt_outlined, color: Colors.black54),
                        label: const Text("Like", style: TextStyle(color: Colors.black54)),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.chat_bubble_outline, color: Colors.black54),
                        label: const Text("Comment", style: TextStyle(color: Colors.black54)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  
                  const Text(
                    "Explora mundos generados aleatoriamente y construye cosas increíbles, desde la casa más sencilla hasta el castillo más grandioso. Juega en modo creativo con recursos ilimitados o extrae en las profundidades del mundo en el modo supervivencia, fabricando armas y armaduras para defenderte de los peligrosos mobs.",
                    style: TextStyle(fontSize: 14, color: Colors.black87, height: 1.5),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    "Crea, explora y sobrevive solo o con amigos en dispositivos móviles o Windows 10. Esta versión incluye un montón de contenido extra para tu aventura en GameShop.",
                    style: TextStyle(fontSize: 14, color: Colors.black54, height: 1.5),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}