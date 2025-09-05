import 'package:flutter/material.dart';

void main() {
  runApp(const BMIApp());
}

class BMIApp extends StatelessWidget {
  const BMIApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI Calculator',
      theme: ThemeData(primarySwatch: Colors.pink),
      home: const BMIScreen(),
    );
  }
}

class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});

  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  final TextEditingController height = TextEditingController();
  final TextEditingController weight = TextEditingController();
  String result = '';
  @override
  void dispose() {
    height.dispose();
    weight.dispose();
    super.dispose();
  }
  void _calculateBMI() {
    final heightInput = double.tryParse(height.text);
    final weightInput = double.tryParse(weight.text);
    if(heightInput != null && weightInput != null) {
      final bmi = weightInput / ((heightInput/100)*(heightInput/100));
      setState(() {
        result = "Your BMI Weight is" + " " + bmi.toStringAsFixed(2);
        height.clear();
        weight.clear();
      });
    }
    else {
      setState(() => result = "Enter a value");
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("BMI Calculator"),
      backgroundColor: Colors.amberAccent, 
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [      
              TextField(
                controller: height,
                decoration: const InputDecoration(labelText: "Height(cm)", ),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: weight,
                decoration: const InputDecoration(labelText: "Weight(kg)"),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: _calculateBMI, 
              child: const Text("Calculate")
              ),
              const SizedBox(height: 20),
              Text(result, style: const TextStyle(fontSize: 22),
              )
            ],
          ),
          ),
      ),
    );
  }
}