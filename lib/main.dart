
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isActive = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Remedial"),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  const Spacer(),

                  // Switch menerima dan mengubah state parent
                  ButtonChangeColor(
                    value: isActive,
                    onChanged: (value) {
                      setState(() {
                        isActive = value;
                      });
                    },
                  ),
                ],
              ),

              // Ketiga rectangle menerima state yang sama
              ButtonColor(isActive: isActive),
            ],
          ),
        ),
      ),
    );
  }
}

class ButtonColor extends StatelessWidget {
  final bool isActive;

  const ButtonColor({
    super.key,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 200,
          height: 100,
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isActive ? Colors.red : Colors.green,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isActive ? Colors.redAccent : Colors.greenAccent,
            ),
          ),
        ),

        Container(
          width: 200,
          height: 100,
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isActive ? Colors.yellow : Colors.yellow,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isActive ? Colors.amber : Colors.yellowAccent,
            ),
          ),
        ),

        Container(
          width: 200,
          height: 100,
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isActive ? const Color.fromARGB(255, 37, 243, 33) : Colors.red,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isActive ? const Color.fromARGB(255, 3, 241, 63) : Colors.redAccent,
            ),
          ),
        ),
      ],
    );
  }
}

class ButtonChangeColor extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const ButtonChangeColor({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: value,
      activeThumbColor: Colors.red,
      onChanged: onChanged,
    );
  }
}
