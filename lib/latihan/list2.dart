import 'package:flutter/material.dart';

class List2 extends StatelessWidget {
  const List2({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> mhs = [
      {"nama": "Mawar", "usia": 17},
      {"nama": "Melati", "usia": 18},
      {"nama": "Anggrek", "usia": 15},
      {"nama": "Kamboja", "usia": 17},
      {"nama": "Lili", "usia": 16},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Latihan Layout")),
      body: ListView.builder(
        itemCount: mhs.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 100,
              decoration: BoxDecoration(
                color: mhs[index]["usia"] < 16
                    ? Colors.red
                    : Colors.blueAccent,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6,
                    offset: Offset(2, 3),
                  ),
                ],
              ),
              child: ListTile(
                title: Text(
                  mhs[index]["nama"],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                subtitle: Text(
                  "Usia: ${mhs[index]["usia"]}",
                  style: const TextStyle(color: Colors.white70),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
