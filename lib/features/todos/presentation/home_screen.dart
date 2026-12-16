import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("To-Do App")),

      body: const Center(child: Text('No Tasks yet')),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print("Button clicked");
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
