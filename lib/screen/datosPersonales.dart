import 'package:flutter/material.dart';
import 'package:flutter_application_5/screen/acercaDeMi.dart';
import 'package:flutter_application_5/screen/estudios.dart';
import 'package:flutter_application_5/screen/home.dart';

class Datospersonales extends StatefulWidget {
  const Datospersonales({super.key});

  @override
  State<Datospersonales> createState() => _DatospersonalesState();
}

class _DatospersonalesState extends State<Datospersonales> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Datos Personales"),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Center(
                child: Text(
                  "Menú de Opciones",
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Inicio"),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const Home())),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Panel de Usuario"),
              onTap: () {Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const Datospersonales()));},
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text("Acerca de"),
              onTap: () {
                  Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const AcercaDeMi()));
              },
            ),
            ListTile(
              leading: Icon(Icons.school),
              title: const Text("Estudio"),
              onTap: () {
                Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const Estudios()));
              },
            ),
          ],
        ),
      ),
      
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage:  AssetImage('https://picsum.photos/330/200'),
              ),
            ),
            SizedBox(height: 40,),
            Center(
              child: Card(
                child: Column(
                    children: [
                        Text("Nombre: Keiner", style: TextStyle(fontSize: 18)),
                        Text("Apellidos: Bastidas Narvaeez", style: TextStyle(fontSize: 18)),
                        Text("Dirección: Calle 32 N 5-8", style: TextStyle(fontSize: 18)),
                        Text("Teléfono: 3219830792", style: TextStyle(fontSize: 18)),
                        Text("Email: bastidasnkeiner21@gmail.com", style: TextStyle(fontSize: 18)),
 
                    ],
                ), 
              ),
            ), 
          ],
        ),
      ),
    );
  }
}   