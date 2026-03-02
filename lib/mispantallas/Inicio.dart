import 'package:flutter/material.dart';

class Inicio extends StatelessWidget {
  const Inicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200], // Fondo gris claro como el wireframe
      appBar: AppBar(
        title: const Text("Inicio Carlos Lozano 6J", style: TextStyle(color: Colors.white, fontSize: 18)),
        backgroundColor: Colors.blue[900], // Color de fondo diferente 1
        actions: const [
          Icon(Icons.help_outline, color: Colors.white), // Icono action 1
          SizedBox(width: 15),
          Icon(Icons.settings, color: Colors.white), // Icono action 2
          SizedBox(width: 15),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 60),
              // LOGO CIRCULAR DEL WIREFRAME (CORREGIDO)
              Container(
                width: 150,
                height: 150,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white, // Fondo blanco para que combine con el logo
                  image: DecorationImage(
                    image: NetworkImage('https://raw.githubusercontent.com/CarlosLozano0257/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/gameshop.jpg'),
                    fit: BoxFit.contain, // Esto evita que el logo se recorte
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text("GAMESHOP APP", textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black54)),
              const SizedBox(height: 50),
              
              // CAMPOS DE TEXTO (USERNAME / PASSWORD)
              const TextField(
                decoration: InputDecoration(
                  labelText: 'USERNAME',
                  labelStyle: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey, width: 2)),
                ),
              ),
              const SizedBox(height: 20),
              const TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'PASSWORD',
                  labelStyle: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey, width: 2)),
                ),
              ),
              const SizedBox(height: 15),
              const Align(
                alignment: Alignment.centerRight,
                child: Text("FORGOT PASSWORD", style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: 12)),
              ),
              const SizedBox(height: 40),
              
              // BOTÓN SIGN IN
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/pantalla2'); // Navega a la pantalla 2
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[400],
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("SIGN IN", style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
                    SizedBox(width: 10),
                    Icon(Icons.arrow_forward, color: Colors.white),
                  ],
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}