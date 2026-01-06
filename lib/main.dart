import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const MyHomePage(title: 'Výpočet strany trojúhelníku'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _controllerA = TextEditingController();
  final TextEditingController _controllerB = TextEditingController();
  
  bool isChecked = false;
  String _vysledek = "";

  void _vypocitej() {
    double? a = double.tryParse(_controllerA.text);
    double? b = double.tryParse(_controllerB.text);

    if (a == null || b == null || a <= 0 || b <= 0) {
      setState(() {
        _vysledek = "Zadej prosím platná čísla!";
      });
      return;
    }



    double vypocet;
    if (isChecked) {
      vypocet = math.sqrt(math.pow(a, 2) + math.pow(b, 2));
    } else {
      if (b > a) {
        vypocet = math.sqrt(math.pow(b, 2) - math.pow(a, 2));
      } else {
        setState(() => _vysledek = "Přepona (b) musí být delší než odvěsna (a)!");
        return;
      }
    }

    setState(() {
      _vysledek = "Výsledek: ${vypocet.toStringAsFixed(2)}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _controllerA,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Strana a (odvěsna)"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _controllerB,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Strana b"),
            ),
            CheckboxListTile(
              title: const Text("Strana b je také odvěsna"),
              subtitle: const Text("Nezaškrtnuto = b je přepona"),
              value: isChecked,
              onChanged: (bool? value) {
                setState(() {
                  isChecked = value!;
                });
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _vypocitej,
              child: const Text("Vypočítat"),
            ),
            const SizedBox(height: 30),
            Text(
              _vysledek,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.deepPurple),
            ),
          ],
        ),
      ),
    );
  }
}