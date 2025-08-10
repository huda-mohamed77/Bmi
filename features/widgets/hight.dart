import 'package:bmi_calculate/core/color_style.dart';
import 'package:bmi_calculate/core/text_style.dart';
import 'package:flutter/material.dart';

class PickerCard extends StatelessWidget {
  final String title;
  final double height;
  final double width;
  final Widget child;

  const PickerCard({
    super.key,
    required this.title,
    required this.height,
    required this.width,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 163, 162, 162),
            spreadRadius: 2,
            blurRadius: 8,
          ),
        ],
        color: Appcolor.cardBackground,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        children: [
          Text(title, style: AppTextStyles.textbottom),
          child,
          // const SizedBox(height: 8),
          // Text(height.toInt().toString(), style: AppTextStyles.bottominput),
        ],
      ),
    );
  }
}
// Container(
    //   height: height,
      // width: width,
    //   margin: const EdgeInsets.all(16),
    //   padding: const EdgeInsets.all(16),
    //   decoration: BoxDecoration(
    //     color: Colors.white,
    //     borderRadius: BorderRadius.circular(32),
    //   ),
    //   // child: Column(
    //   //   crossAxisAlignment: CrossAxisAlignment.start,
    //   //   children: [
    //   //     Text(
    //   //       title,
    //   //       style: const TextStyle(
    //   //         fontSize: 16,
    //   //         color: Colors.black,
    //   //         fontWeight: FontWeight.bold,
    //   //       ),
    //   //     ),
    //   //     child,
    //   //   ],
    //   // ),
    // );