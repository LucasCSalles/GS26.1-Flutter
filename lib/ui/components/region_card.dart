import 'package:flutter/material.dart';
import '../../model/region_model.dart';
import 'risk_badge.dart';

class RegionCard extends StatelessWidget {
  final RegionModel region;

  const RegionCard({super.key, required this.region});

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
                  Text(
                    region.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  RiskBadge(riskLevel: region.riskLevel),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _StatItem(
                      label: 'Risco',
                      value: '${region.riskPercentage}%',
                    ),
                  ),
                  Expanded(
                    child: _StatItem(
                      label: 'Fluxo',
                      value: '${region.congestionLevel}%',
                    ),
                  ),
                  Expanded(
                    child: _StatItem(
                      label: 'Alertas',
                      value: '${region.activeAlerts}',
                    ),
                  ),
                  Expanded(
                    child: _StatItem(
                      label: 'Rotas',
                      value: '${region.monitoredRoutes}',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                region.prediction,
                style: const TextStyle(color: Color(0xFF8BAAB8), fontSize: 13),
              ),
              if (region.minutesToImpact > 0)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    'Impacto em ${region.minutesToImpact} min',
                    style: const TextStyle(
                      color: Color(0xFFFF9F0A),
                      fontWeight: FontWeight.bold,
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

class _StatItem extends StatelessWidget {
  final String label;
  final String value;

  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF00D4FF),
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(color: Color(0xFF8BAAB8), fontSize: 11),
        ),
      ],
    );
  }
}
