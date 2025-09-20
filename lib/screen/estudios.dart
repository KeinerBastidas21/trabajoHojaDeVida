import 'package:flutter/material.dart';
import 'package:flutter_application_5/screen/acercaDeMi.dart';
import 'package:flutter_application_5/screen/datosPersonales.dart';
import 'package:flutter_application_5/screen/home.dart';

class Estudios extends StatefulWidget {
  const Estudios({super.key});

  @override
  State<Estudios> createState() => _EstudiosState();
}

class _EstudiosState extends State<Estudios> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Estudios"),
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
              title: const Text("Acerca de mi"),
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
        itemCount: estudios.length,
        itemBuilder: (context, index) {
          final est = estudios[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Icon(Icons.school),
              title: Text("${est['nivel']} - ${est['institucion']}"),
              subtitle: Text("Año: ${est['año']}"),
            ),
          );
        },
      ),
    );
  }
}

final List<Map<String, String>> estudios = const [
  {"nivel": "Bachiller", "institucion": "Colegio San José", "año": "2008"},
  {"nivel": "Técnico", "institucion": "Instituto Técnico Central", "año": "2010"},
  {"nivel": "Tecnólogo", "institucion": "SENA - Desarrollo de Software", "año": "2013"},
  {"nivel": "Profesión", "institucion": "Universidad de los Andes - Ingeniería de Sistemas", "año": "2017"},
  {"nivel": "Especialización", "institucion": "Universidad Javeriana - Gerencia de Proyectos", "año": "2019"},
  {"nivel": "Maestría", "institucion": "Universidad Nacional - Ciencias de la Computación", "año": "2021"},
  {"nivel": "Diplomado", "institucion": "Politécnico Grancolombiano - Seguridad Informática", "año": "2022"},
  {"nivel": "Curso", "institucion": "Platzi - Desarrollo Web Full Stack", "año": "2022"},
  {"nivel": "Curso", "institucion": "Alura - Data Science", "año": "2022"},
  {"nivel": "Curso", "institucion": "Google Actívate - Marketing Digital", "año": "2023"},
  {"nivel": "Curso", "institucion": "Coursera - Machine Learning", "año": "2023"},
  {"nivel": "Curso", "institucion": "EdX - Inteligencia Artificial", "año": "2023"},
  {"nivel": "Curso", "institucion": "Udemy - Flutter & Dart", "año": "2023"},
  {"nivel": "Curso", "institucion": "LinkedIn Learning - Agile Scrum", "año": "2023"},
  {"nivel": "Curso", "institucion": "FreeCodeCamp - Frontend Libraries", "año": "2024"},
  {"nivel": "Curso", "institucion": "Cisco Networking Academy - CCNA", "año": "2024"},
  {"nivel": "Curso", "institucion": "Microsoft Learn - Azure Fundamentals", "año": "2024"},
  {"nivel": "Curso", "institucion": "AWS Academy - Cloud Practitioner", "año": "2024"},
  {"nivel": "Curso", "institucion": "HarvardX - Data Science", "año": "2024"},
  {"nivel": "Curso", "institucion": "MIT OpenCourseWare - Computer Science", "año": "2024"},
];
