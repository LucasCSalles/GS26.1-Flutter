import 'package:flutter/material.dart';
import '../../model/alert_model.dart';
import '../../model/route_model.dart';
import '../../repository/alert_repository.dart';
import '../../repository/route_repository.dart';
import '../components/alert_card.dart';
import '../components/via_orbit_top_bar.dart';
import 'alerts_screen.dart';
import 'routes_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late List<RouteModel> routesState;
  late List<AlertModel> alertsState;

  @override
  void initState() {
    super.initState();
    routesState = getAllRoutes();
    alertsState = getAllAlerts();
  }

  int countCriticalRoutes() {
    int total = 0;

    for (final route in routesState) {
      if (route.riskLevel == 'Crítico') {
        total++;
      }
    }

    return total;
  }

  int countActiveAlerts() {
    int total = 0;

    for (final alert in alertsState) {
      if (alert.isActive) {
        total++;
      }
    }

    return total;
  }

  void openScreen(Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    final criticalRoutes = countCriticalRoutes();
    final activeAlerts = countActiveAlerts();

    return Scaffold(
      backgroundColor: const Color(0xFF0A1628),
      appBar: const ViaOrbitTopBar(),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: const Color(0xFF112240),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Status da cidade',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    criticalRoutes > 0
                        ? '$criticalRoutes rota(s) em estado crítico. Monitoramento intensificado.'
                        : 'Todas as rotas dentro dos parâmetros normais.',
                    style: const TextStyle(color: Color(0xFF8BAAB8)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _StatCard(label: 'Rotas', value: '${routesState.length}'),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _StatCard(label: 'Alertas', value: '$activeAlerts'),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _StatCard(label: 'Críticas', value: '$criticalRoutes'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'Alertas recentes',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          AlertCard(alert: alertsState[0]),
          AlertCard(alert: alertsState[1]),
          AlertCard(alert: alertsState[2]),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => openScreen(const RoutesScreen()),
              child: const Text('Ver todas as rotas'),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => openScreen(const AlertsScreen()),
              child: const Text('Ver todos os alertas'),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;

  const _StatCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF112240),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                color: Color(0xFF00D4FF),
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFF8BAAB8), fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
