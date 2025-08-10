import 'package:bmi_calculate/core/color_style.dart';
import 'package:bmi_calculate/core/text_style.dart';
import 'package:bmi_calculate/features/widgets/result_popup.dart';
import 'package:bmi_calculate/features/widgets/value_card.dart';
import 'package:flutter/material.dart';

class BmiInputScreen extends StatefulWidget {
  final String gender;
  const BmiInputScreen({super.key, required this.gender});
  @override
  State<BmiInputScreen> createState() => _BmiInputScreenState();
}

class _BmiInputScreenState extends State<BmiInputScreen> {
  int weight = 65;
  int age = 26;
  double height = 170;

  double calculateBmi() {
    return weight / ((height / 100) * (height / 100));
  }

  void showResultPopup() {
    showDialog(
      context: context,
      builder: (_) => ResultPopup(
        bmi: calculateBmi(),
        weight: weight,
        height: height,
        age: age,
        gender: widget.gender,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(text: "BMI ", style: AppTextStyles.textleft),
                  TextSpan(text: "Calculator", style: AppTextStyles.textright),
                ],
              ),
            ),

            const SizedBox(height: 24),
            const Text(
              "Please Modify the values",
              style: TextStyle(fontSize: 24, color: Colors.black),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: ValueCard(
                    title: "Weight (kg)",
                    value: weight,
                    onAdd: () => setState(() => weight++),
                    onRemove: () => setState(() => weight--),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: ValueCard(
                    title: "Age",
                    value: age,
                    onAdd: () => setState(() => age++),
                    onRemove: () => setState(() => age--),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 163, 162, 162),
                    spreadRadius: 2,
                    blurRadius: 8,
                  ),
                ],
                color: Appcolor.cardBackground,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Text("Height (cm)", style: AppTextStyles.textbottom),
                  const SizedBox(height: 8),
                  Text(
                    height.toInt().toString(),
                    style: AppTextStyles.bottominput,
                  ),

                  Slider(
                    value: height,
                    min: 100,
                    max: 220,
                    activeColor: Appcolor.primaryGreen,
                    onChanged: (double newValue) {
                      setState(() {
                        height = newValue;
                      });
                    },
                  ),
                ],
              ),
            ),

            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 70,
              child: ElevatedButton(
                onPressed: showResultPopup,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text("Calculate", style: AppTextStyles.bottom),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
