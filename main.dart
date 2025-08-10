import 'package:bmi_calculate/features/input/input_screan1.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(BmiAPP());
}

class BmiAPP extends StatelessWidget {
  const BmiAPP({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: GenderScreen());
  }
}
