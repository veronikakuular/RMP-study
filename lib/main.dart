import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Lab 1',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Lab 1 - Basic Layout'),
      ),
      body: Column(
        children: [
          // Первый контейнер
          Container(
            width: double.infinity,
            height: 100,
            color: Colors.blue,
            child: const Center(
              child: Text(
                'Верхний контейнер',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          
          // Row с тремя текстовыми элементами
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Текст 1'),
                Text('Текст 2'),
                Text('Текст 3'),
              ],
            ),
          ),
          
          // Второй контейнер
          Container(
            width: double.infinity,
            height: 150,
            color: Colors.green,
            child: const Center(
              child: Text(
                'Нижний контейнер',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}