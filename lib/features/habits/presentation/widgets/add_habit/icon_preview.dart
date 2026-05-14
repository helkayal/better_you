import 'package:flutter/material.dart';

class IconPreview extends StatelessWidget {
  final int colorValue;
  final String icon;
  final VoidCallback onTap;

  const IconPreview({
    super.key,
    required this.colorValue,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.shortestSide >= 600;
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    final radius = (isTablet ? 48.0 : 28.0) * textScale;

    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: radius,
        backgroundColor: Color(colorValue),
        child: Text(
          icon,
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
            fontSize: (isTablet ? 50.0 : 32.0) * textScale,
          ),
        ),
      ),
    );
  }
}
