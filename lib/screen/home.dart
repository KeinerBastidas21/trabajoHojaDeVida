import 'package:flutter/material.dart';
import 'package:flutter_application_5/screen/acercaDeMi.dart';
import 'package:flutter_application_5/screen/datosPersonales.dart';
import 'package:flutter_application_5/screen/empleo.dart';
import 'package:flutter_application_5/screen/estudios.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hoja de Vida"),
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
              onTap: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const Home())),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Panel de Usuario"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const Datospersonales()));
              },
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
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SizedBox(
            height: 20,
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.account_circle, size: 40),
            title: const Text("Datos Personales"),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const Datospersonales()));
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info, size: 40),
            title: const Text("Acerca de mí"),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const AcercaDeMi()));
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.school, size: 40),
            title: const Text("Estudios"),
            onTap: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const Estudios()));
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.work, size: 40),
            title: const Text("Empleos"),
            onTap: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const Empleo()));
            },
          ),
          const Divider(),
        ],
      ),
    );
  }
}
