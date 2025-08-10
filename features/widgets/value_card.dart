import 'package:bmi_calculate/core/color_style.dart';
import 'package:bmi_calculate/core/text_style.dart';
import 'package:flutter/material.dart';

class ValueCard extends StatelessWidget {
  final String title;
  final int value;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  const ValueCard({
    super.key,
    required this.title,
    required this.value,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: AppTextStyles.textbottom),
          const SizedBox(height: 8),
          Text("$value", style: AppTextStyles.bottominput),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _circleButton(Icons.remove, onRemove),
              const SizedBox(width: 10),
              _circleButton(Icons.add, onAdd),
            ],
          ),
        ],
      ),
    );
  }

  Widget _circleButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: CircleAvatar(
        radius: 18,
        backgroundColor: Colors.white,
        child: Icon(icon, color: Color(0xFFCE922A)),
      ),
    );
  }
}
