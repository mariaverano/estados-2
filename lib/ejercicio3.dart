import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ColorModel(),
      child: const MyApp(),
    ),
  );
}

class ColorModel with ChangeNotifier {
  Color _color = Colors.blue;

  Color get color => _color;

  void cambiarColor(Color nuevoColor) {
    _color = nuevoColor;
    notifyListeners();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Selector de Color')),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Consumer<ColorModel>(
              builder: (context, colorModel, _) {
                return Container(
                  width: 100,
                  height: 100,
                  color: colorModel.color,
                );
              },
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 10,
              children: [
                Colors.red,
                Colors.green,
                Colors.orange,
                Colors.purple,
              ].map((color) {
                return ElevatedButton(
                  onPressed: () {
                    context.read<ColorModel>().cambiarColor(color);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color,
                  ),
                  child: const SizedBox(width: 24, height: 24),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
