import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final double fontSize;
  final bool showIcon;

  const AppLogo({super.key, this.fontSize = 22, this.showIcon = true});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showIcon)
          const Icon(Icons.satellite_alt, color: Color(0xFF00D4FF), size: 24),
        if (showIcon) const SizedBox(width: 8),
        Text(
          'ViaOrbit',
          style: TextStyle(
            color: Colors.white,
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
