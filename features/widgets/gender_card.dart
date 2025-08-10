import 'package:flutter/material.dart';

class GenderCard extends StatelessWidget {
  final String gender;
  final String mainImage;
  final String iconImage;
  final bool isSelected;
  final Color selectedColor;
  final Color defaultColor;
  final Function() onTap;

  const GenderCard({
    super.key,
    required this.gender,
    required this.mainImage,
    required this.iconImage,
    required this.isSelected,
    required this.selectedColor,
    required this.defaultColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 150,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: const Color.fromARGB(255, 164, 162, 162),
                spreadRadius: 2,
                blurRadius: 8,
              ),
            ],
            color: isSelected ? selectedColor : defaultColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                gender,
                style: const TextStyle(
                  fontSize: 32,

                  fontWeight: FontWeight.w600,
                ),
              ),

              Stack(
                alignment: Alignment.topRight,
                children: [
                  Image.asset(mainImage, height: 120),
                  Positioned(
                    top: 3,
                    left: 3,
                    child: Image.asset(iconImage, height: 50),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
