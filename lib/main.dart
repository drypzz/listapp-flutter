import 'package:flutter/material.dart';
import 'pages/broken_list_page.dart';
import 'pages/broken_grid_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Otimizado',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        textTheme: const TextTheme(bodyMedium: TextStyle(fontSize: 20)),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('🚀')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => counter++),
        child: const Icon(Icons.refresh),
      ),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Notícias'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const OptimizedListPage()),
            ),
          ),
          ListTile(
            title: const Text('Catálogo'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const OptimizedGridPage()),
            ),
          ),
        ],
      ),
    );
  }
}
