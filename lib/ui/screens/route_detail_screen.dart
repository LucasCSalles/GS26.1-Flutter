import 'package:flutter/material.dart';
import '../../model/route_model.dart';
import '../components/risk_badge.dart';
import '../components/via_orbit_top_bar.dart';

class RouteDetailScreen extends StatelessWidget {
  final RouteModel route;

  const RouteDetailScreen({super.key, required this.route});

  List<Widget> buildRiskFactors() {
    final widgets = <Widget>[];

    for (final factor in route.riskFactors) {
      widgets.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('• ', style: TextStyle(color: Color(0xFF00D4FF))),
              Expanded(
                child: Text(
                  factor,
                  style: const TextStyle(color: Color(0xFF8BAAB8), fontSize: 14),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return widgets;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1628),
      appBar: const ViaOrbitTopBar(),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            route.name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${route.origin} → ${route.destination}',
            style: const TextStyle(color: Color(0xFF8BAAB8), fontSize: 14),
          ),
          const SizedBox(height: 16),
          Card(
            color: const Color(0xFF112240),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Análise da rota',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      RiskBadge(riskLevel: route.riskLevel),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _DetailItem(
                          label: 'Tempo',
                          value: '${route.estimatedMinutes} min',
                        ),
                      ),
                      Expanded(
                        child: _DetailItem(
                          label: 'Congest.',
                          value: '${route.congestionProbability}%',
                        ),
                      ),
                      Expanded(
                        child: _DetailItem(
                          label: 'Estab.',
                          value: '${route.stabilityRating}%',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Fatores de risco',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: buildRiskFactors(),
          ),
          const SizedBox(height: 20),
          Card(
            color: const Color(0xFF112240),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Recomendação ORBITA GRID',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    route.recommendation,
                    style: const TextStyle(color: Color(0xFF8BAAB8), fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
          if (route.alternativeName != null)
            Card(
              color: const Color(0xFF112240),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Rota alternativa',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      route.alternativeName!,
                      style: const TextStyle(color: Color(0xFF00D4FF), fontSize: 15),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${route.alternativeMinutes} min · ${route.alternativeProbability}% de congestionamento',
                      style: const TextStyle(color: Color(0xFF8BAAB8), fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Navegação iniciada em ${route.name}.')),
              );
            },
            child: const Text('Iniciar navegação'),
          ),
        ],
      ),
    );
  }
}

class _DetailItem extends StatelessWidget {
  final String label;
  final String value;

  const _DetailItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF00D4FF),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(color: Color(0xFF8BAAB8), fontSize: 12),
        ),
      ],
    );
  }
}
