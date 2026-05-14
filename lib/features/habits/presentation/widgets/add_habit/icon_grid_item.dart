import 'package:flutter/material.dart';

class IconGridItem extends StatelessWidget {
  final String icon;
  final bool isSelected;
  final Color selectedColor;
  final Color unselectedColor;
  final VoidCallback onTap;

  const IconGridItem({
    super.key,
    required this.icon,
    required this.isSelected,
    required this.selectedColor,
    required this.unselectedColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? selectedColor : unselectedColor;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color, width: 1),
        ),
        alignment: Alignment.center,
        child: Text(
          icon,
          style: TextStyle(
            fontSize: 26 * MediaQuery.textScalerOf(context).scale(1),
          ),
        ),
      ),
    );
  }
}
