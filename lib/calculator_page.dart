import 'package:flutter/material.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  // Controller untuk menangkap input dari TextField [cite: 199, 200]
  final TextEditingController _num1Controller = TextEditingController();
  final TextEditingController _num2Controller = TextEditingController();

  String _result = "Hasil perhitungan";

  void _calculate(String operation) {
    setState(() {
      // Mengambil nilai input dan mengubahnya ke double
      double? n1 = double.tryParse(_num1Controller.text);
      double? n2 = double.tryParse(_num2Controller.text);

      // Validasi Minimal: Input tidak boleh kosong [cite: 210]
      if (n1 == null || n2 == null) {
        _result = "Input tidak boleh kosong!";
        return;
      }

      // Logika Operasi Matematika
      switch (operation) {
        case '+':
          _result = "Hasil: ${n1 + n2}";
          break;
        case '-':
          _result = "Hasil: ${n1 - n2}";
          break;
        case 'x':
          _result = "Hasil: ${n1 * n2}";
          break;
        case '/':
          // Validasi Minimal: Pembagian dengan nol
          if (n2 == 0) {
            _result = "Error: Pembagian nol!";
          } else {
            _result = "Hasil: ${n1 / n2}";
          }
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          // Input angka pertama [cite: 199]
          TextField(
            controller: _num1Controller,
            decoration: const InputDecoration(
              labelText: "Angka Pertama",
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 15),
          // Input angka kedua [cite: 200]
          TextField(
            controller: _num2Controller,
            decoration: const InputDecoration(
              labelText: "Angka Kedua",
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 25),
          // Baris tombol operasi [cite: 201]
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () => _calculate('+'),
                child: const Text("+"),
              ),
              ElevatedButton(
                onPressed: () => _calculate('-'),
                child: const Text("-"),
              ),
              ElevatedButton(
                onPressed: () => _calculate('x'),
                child: const Text("x"),
              ),
              ElevatedButton(
                onPressed: () => _calculate('/'),
                child: const Text("÷"),
              ),
            ],
          ),
          const SizedBox(height: 40),
          // Menampilkan hasil [cite: 207]
          Text(
            _result,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
