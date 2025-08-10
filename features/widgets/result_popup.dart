import 'package:bmi_calculate/core/color_style.dart';
import 'package:bmi_calculate/core/text_style.dart';
import 'package:flutter/material.dart';

class ResultPopup extends StatelessWidget {
  final double bmi;
  final int weight;
  final double height;
  final int age;
  final String gender;

  const ResultPopup({
    super.key,
    required this.bmi,
    required this.weight,
    required this.height,
    required this.age,
    required this.gender,
  });

  String getBmiStatus() {
    if (bmi < 18.5) return "Underweight";
    if (bmi < 24.9) return "Normal";
    if (bmi < 29.9) return "Overweight";
    return "Obese";
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      shadowColor: Appcolor.textDark,
      elevation: 10,
      backgroundColor: Color(0xFFF0F8EC),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text("Your BMI:", style: TextStyle(fontSize: 18)),
          Text(bmi.toStringAsFixed(1), style: AppTextStyles.textright),
          Text(getBmiStatus(), style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text("$weight kg\nWeight", textAlign: TextAlign.center),
              Text(
                "${height.toStringAsFixed(0)} cm\nHeight",
                textAlign: TextAlign.center,
              ),
              Text("$age\nAge", textAlign: TextAlign.center),
              Text(
                " ${gender == 'male' ? 'Male' : 'Female'}\nGender",
                textAlign: TextAlign.center,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            "Healthy weight for the height:\n${(18.5 * (height / 100) * (height / 100)).toStringAsFixed(1)} kg - ${(24.9 * (height / 100) * (height / 100)).toStringAsFixed(1)} kg",
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            child: const Text("Close", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
