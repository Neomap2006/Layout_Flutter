import 'package:flutter/material.dart';

class List1 extends StatelessWidget {
  const List1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Latihan Layout")),
      body: ListView(
        children: [
          ListTile(
            title: Text("NEO M.A.P"),
            subtitle: Text("Manager"),
            leading: Icon(Icons.person),
            hoverColor: Colors.blue,
          ),
        ],
      ),
    );
  }
}
