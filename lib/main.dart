import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MostrarOcultarPassword());
  }
}

class MostrarOcultarPassword extends StatefulWidget {
  @override
  _MostrarOcultarPasswordState createState() =>
      _MostrarOcultarPasswordState();
}

class _MostrarOcultarPasswordState extends State<MostrarOcultarPassword> {
  bool _obscureText = true;

  void _togglePasswordVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mostrar/Ocultar Password')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              obscureText: _obscureText,
              decoration: InputDecoration(
                labelText: 'contraseña',
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscureText
                        ? Icons.visibility
                        : Icons.visibility_off,
                  ),
                  onPressed: _togglePasswordVisibility,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

