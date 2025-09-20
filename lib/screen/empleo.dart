import 'package:flutter/material.dart';
import 'package:flutter_application_5/screen/acercaDeMi.dart';
import 'package:flutter_application_5/screen/datosPersonales.dart';
import 'package:flutter_application_5/screen/estudios.dart';
import 'package:flutter_application_5/screen/home.dart';

class Empleo extends StatefulWidget {
  const Empleo({super.key});

  @override
  State<Empleo> createState() => _EmpleoState();
}

class _EmpleoState extends State<Empleo> {
  @override
  Widget build(BuildContext context) {
   return Scaffold(
      appBar: AppBar(
        title: const Text("Empleos"),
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
              title: const Text("Estudios"),
              onTap: () {
                Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const Estudios()));
              },
            ),
          ],
        ),
      ),
      body: ListView.builder(
        itemCount: empleos.length,
        itemBuilder: (context, index) {
          final emp = empleos[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: const Icon(Icons.work),
              title: Text("${emp['cargo']} - ${emp['empresa']}"),
              subtitle: Text("Año: ${emp['año']}"),
            ),
          );
        },
      ),
    );
  }
}

final List<Map<String, String>> empleos = const [
  {"cargo": "Asistente Contable", "empresa": "Postobón", "año": "2014"},
  {"cargo": "Soporte de Redes", "empresa": "ETB", "año": "2015"},
  {"cargo": "Practicante de Sistemas", "empresa": "Universidad Nacional", "año": "2016"},
  {"cargo": "Analista de Infraestructura", "empresa": "Colpatria", "año": "2017"},
  {"cargo": "Tester QA", "empresa": "TCS", "año": "2018"},
  {"cargo": "Programador Junior", "empresa": "Davivienda", "año": "2019"},
  {"cargo": "Full Stack Developer", "empresa": "Bancolombia", "año": "2020"},
  {"cargo": "Scrum Master", "empresa": "Sura", "año": "2020"},
  {"cargo": "Consultor SAP", "empresa": "KPMG", "año": "2021"},
  {"cargo": "Especialista en Ciberseguridad", "empresa": "Oracle", "año": "2022"},
  {"cargo": "Mobile Developer", "empresa": "Nequi", "año": "2022"},
  {"cargo": "Arquitecto Cloud", "empresa": "Google Cloud", "año": "2023"},
  {"cargo": "Data Scientist", "empresa": "Falabella", "año": "2023"},
  {"cargo": "Tech Lead", "empresa": "Nubank", "año": "2024"},
  {"cargo": "CTO", "empresa": "Startup Innovadora", "año": "2024"},
];
