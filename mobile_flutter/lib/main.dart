import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Liste des Étudiants',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const EtudiantsListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class EtudiantsListScreen extends StatefulWidget {
  const EtudiantsListScreen({super.key});

  @override
  State<EtudiantsListScreen> createState() => _EtudiantsListScreenState();
}

class _EtudiantsListScreenState extends State<EtudiantsListScreen> {
  List<dynamic> etudiants = [];
  bool isLoading = true;

  // URL pour Chrome (localhost fonctionne directement)
  final String apiUrl = "http://localhost:8080/api/etudiants";

  Future<void> fetchEtudiants() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        setState(() {
          etudiants = json.decode(response.body);
          isLoading = false;
        });
      } else {
        print("Erreur HTTP : ${response.statusCode}");
        setState(() => isLoading = false);
      }
    } catch (e) {
      print("Erreur connexion : $e");
      setState(() => isLoading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    fetchEtudiants();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Liste des Étudiants')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: etudiants.length,
              itemBuilder: (context, index) {
                final e = etudiants[index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: const Icon(Icons.school, size: 50, color: Colors.blue),
                    title: Text(e['nom'], style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('CIN : ${e['cin']}'),
                    trailing: Text(e['dateNaissance'].toString().substring(0, 10)),
                  ),
                );
              },
            ),
    );
  }
}