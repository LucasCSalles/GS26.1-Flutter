import 'package:flutter/material.dart';
import '../../model/route_model.dart';
import 'risk_badge.dart';

class RouteCard extends StatelessWidget {
  final RouteModel route;
  final Function(RouteModel)? onViewDetails;

  const RouteCard({super.key, required this.route, this.onViewDetails});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        color: const Color(0xFF112240),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      route.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  RiskBadge(riskLevel: route.riskLevel),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                '${route.origin} → ${route.destination}',
                style: const TextStyle(color: Color(0xFF8BAAB8), fontSize: 13),
              ),
              const SizedBox(height: 8),
              Text(
                'Tempo estimado: ${route.estimatedMinutes} min',
                style: const TextStyle(color: Color(0xFF8BAAB8), fontSize: 13),
              ),
              Text(
                'Chance de congestionamento: ${route.congestionProbability}%',
                style: const TextStyle(color: Color(0xFF8BAAB8), fontSize: 13),
              ),
              if (onViewDetails != null)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        onViewDetails!(route);
                      },
                      child: const Text('Ver detalhes'),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
