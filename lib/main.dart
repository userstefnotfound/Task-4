import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Layouts',
      home: const LayoutExamplesScreen(),
    );
  }
}

class LayoutExamplesScreen extends StatelessWidget {
  const LayoutExamplesScreen({super.key});

  List<Widget> get _boxes => [
        Container(width: 60, height: 60, color: Colors.red),
        Container(width: 60, height: 60, color: Colors.yellow),
        Container(width: 60, height: 60, color: Colors.blue),
      ];

  List<Widget> get _stretchBoxesRow => [
        Container(width: 60, color: Colors.red),
        Container(width: 60, color: Colors.yellow),
        Container(width: 60, color: Colors.blue),
      ];

  List<Widget> get _stretchBoxesCol => [
        Container(height: 60, color: Colors.red),
        Container(height: 60, color: Colors.yellow),
        Container(height: 60, color: Colors.blue),
      ];

  List<Widget> get _baselineBoxes => [
        Container(color: Colors.red, child: const Text('Text', style: TextStyle(fontSize: 50, color: Colors.transparent))),
        Container(color: Colors.yellow, child: const Text('Text', style: TextStyle(fontSize: 30, color: Colors.transparent))),
        Container(color: Colors.blue, child: const Text('Text', style: TextStyle(fontSize: 14, color: Colors.transparent))),
      ];

  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [
      // 1. MainAxisAlignment - ROW
      ...MainAxisAlignment.values.map((alignment) => _buildPage(
            title: 'MainAxisAlignment.${alignment.name}',
            child: Row(
              mainAxisAlignment: alignment,
              children: _boxes,
            ),
          )),

      ...MainAxisAlignment.values.map((alignment) => _buildPage(
            title: 'MainAxisAlignment.${alignment.name}',
            child: Column(
              mainAxisAlignment: alignment,
              children: _boxes,
            ),
          )),

      ...CrossAxisAlignment.values.map((alignment) {
        List<Widget> children = _boxes;
        if (alignment == CrossAxisAlignment.stretch) children = _stretchBoxesRow;
        if (alignment == CrossAxisAlignment.baseline) children = _baselineBoxes;

        return _buildPage(
          title: 'CrossAxisAlignment.${alignment.name}',
          child: Container(
            height: 250, 
            color: Colors.transparent,
            child: Row(
              crossAxisAlignment: alignment,
              textBaseline: alignment == CrossAxisAlignment.baseline ? TextBaseline.alphabetic : null,
              children: children,
            ),
          ),
        );
      }),

      ...CrossAxisAlignment.values.map((alignment) {
        List<Widget> children = _boxes;
        if (alignment == CrossAxisAlignment.stretch) children = _stretchBoxesCol;
        if (alignment == CrossAxisAlignment.baseline) children = _baselineBoxes;

        return _buildPage(
          title: 'CrossAxisAlignment.${alignment.name}',
          child: Container(
            width: 250, 
            color: Colors.transparent,
            child: Column(
              crossAxisAlignment: alignment,
              textBaseline: alignment == CrossAxisAlignment.baseline ? TextBaseline.alphabetic : null,
              children: children,
            ),
          ),
        );
      }),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Task 4 - Ordaniza', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: PageView(
        children: pages,
      ),
    );
  }

  Widget _buildPage({required String title, required Widget child}) {
    return Container(
      color: const Color(0xFFFCF8FF), 
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
          ),
          const SizedBox(height: 20), 
          Expanded(child: child),
        ],
      ),
    );
  }
}