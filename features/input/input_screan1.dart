import 'package:bmi_calculate/core/color_style.dart';
import 'package:bmi_calculate/core/text_style.dart';
import 'package:bmi_calculate/features/input/input_screen2.dart';
import 'package:bmi_calculate/features/widgets/gender_card.dart';
import 'package:flutter/material.dart';

class GenderScreen extends StatefulWidget {
  const GenderScreen({super.key});

  @override
  State<GenderScreen> createState() => _GenderScreenState();
}

class _GenderScreenState extends State<GenderScreen> {
  String? selectedGender;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(text: "BMI ", style: AppTextStyles.textleft),
                    TextSpan(
                      text: "Calculator",
                      style: AppTextStyles.textright,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
              const Text(
                "Please choose your gender",
                style: TextStyle(fontSize: 24, color: Colors.black),
              ),
              const SizedBox(height: 20),

              Expanded(
                child: Column(
                  children: [
                    GenderCard(
                      gender: "Male",
                      mainImage: 'assets/Group (1).png',
                      iconImage: 'assets/Group.png',
                      isSelected: selectedGender == 'male',
                      selectedColor: Colors.green[100]!,
                      defaultColor: Appcolor.malecolor,
                      onTap: () {
                        setState(() {
                          selectedGender = 'male';
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    GenderCard(
                      gender: "Female",
                      mainImage: 'assets/Group (10).png',
                      iconImage: 'assets/Group (3).png',
                      isSelected: selectedGender == 'female',
                      selectedColor: const Color.fromARGB(255, 248, 226, 177),
                      defaultColor: Appcolor.femalecolor,
                      onTap: () {
                        setState(() {
                          selectedGender = 'female';
                        });
                      },
                    ),

                    const Spacer(),

                    SizedBox(
                      width: double.infinity,
                      height: 70,
                      child: ElevatedButton(
                        onPressed: selectedGender == null
                            ? null
                            : () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        BmiInputScreen(gender: selectedGender!),
                                  ),
                                );
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Continue",
                          style: AppTextStyles.bottom,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
