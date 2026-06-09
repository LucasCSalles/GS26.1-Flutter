import 'package:flutter/material.dart';
import '../../model/alert_model.dart';

class AlertCard extends StatelessWidget {
  final AlertModel alert;

  const AlertCard({super.key, required this.alert});

  Color get _severityColor {
    switch (alert.severity) {
      case 'Crítico':
        return const Color(0xFFBF5AF2);
      case 'Perigo':
        return const Color(0xFFFF453A);
      case 'Atenção':
        return const Color(0xFFFF9F0A);
      default:
        return const Color(0xFF00D4FF);
    }
  }

  IconData get _typeIcon {
    switch (alert.type) {
      case 'Alagamento':
        return Icons.water_drop_outlined;
      case 'Congestionamento':
        return Icons.traffic_outlined;
      case 'Acidente':
        return Icons.car_crash_outlined;
      case 'Bloqueio':
        return Icons.block_outlined;
      case 'Climático':
        return Icons.cloud_outlined;
      default:
        return Icons.info_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        color: const Color(0xFF112240),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(_typeIcon, color: _severityColor, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      alert.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      alert.description,
                      style: const TextStyle(
                        color: Color(0xFF8BAAB8),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      alert.severity,
                      style: TextStyle(
                        color: _severityColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${alert.region} • ${alert.timeAgo}',
                      style: const TextStyle(
                        color: Color(0xFF8BAAB8),
                        fontSize: 12,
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
