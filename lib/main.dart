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
      title: 'Convertidor a Binario',
      home: const ConvertidorBinario(),
    );
  }
}

class ConvertidorBinario extends StatefulWidget {
  const ConvertidorBinario({super.key});

  @override
  State<ConvertidorBinario> createState() => _ConvertidorBinarioState();
}

class _ConvertidorBinarioState extends State<ConvertidorBinario> {
  final TextEditingController _controller = TextEditingController();
  String _resultado = "";

  void convertirABinario() {
    setState(() {
      int numero = int.tryParse(_controller.text) ?? 0;
      _resultado = numero.toRadixString(2);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Convertidor Decimal a Binario'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Ingrese un número decimal',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: convertirABinario,
              child: const Text('Convertir'),
            ),
            const SizedBox(height: 20),
            Text(
              'Resultado en binario:',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            Text(
              _resultado,
              style: const TextStyle(
                  fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
