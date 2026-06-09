import 'package:flutter/material.dart';

class RiskBadge extends StatelessWidget {
  final String riskLevel;

  const RiskBadge({super.key, required this.riskLevel});

  Color get _color {
    switch (riskLevel) {
      case 'Baixo':
        return const Color(0xFF34C759);
      case 'Médio':
        return const Color(0xFFFF9F0A);
      case 'Alto':
        return const Color(0xFFFF453A);
      case 'Crítico':
        return const Color(0xFFBF5AF2);
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _color),
      ),
      child: Text(
        riskLevel,
        style: TextStyle(
          color: _color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
