import 'package:flutter/material.dart';
import '../../model/alert_model.dart';
import '../../repository/alert_repository.dart';
import '../components/alert_card.dart';
import '../components/via_orbit_top_bar.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  late List<AlertModel> alertsState;
  late List<String> filtersState;
  String selectedFilter = 'Todos';

  @override
  void initState() {
    super.initState();
    alertsState = getAllAlerts();
    filtersState = [
      'Todos',
      'Congestionamento',
      'Alagamento',
      'Acidente',
      'Bloqueio',
      'Climático',
    ];
  }

  void applyFilter(String filter) {
    setState(() {
      selectedFilter = filter;

      if (filter == 'Todos') {
        alertsState = getAllAlerts();
      } else {
        alertsState = getAlertsByType(filter);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1628),
      appBar: const ViaOrbitTopBar(),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            const Text(
              'Alertas urbanos',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: filtersState.length,
                separatorBuilder: (context, index) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final filter = filtersState[index];
                  final label = filter == selectedFilter ? '✓ $filter' : filter;

                  return ElevatedButton(
                    onPressed: () => applyFilter(filter),
                    child: Text(label),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '${alertsState.length} alerta(s) encontrado(s)',
              style: const TextStyle(color: Color(0xFF8BAAB8), fontSize: 13),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: alertsState.isEmpty
                  ? const Center(
                      child: Text(
                        'Nenhum alerta encontrado para este filtro.',
                        style: TextStyle(color: Color(0xFF8BAAB8)),
                      ),
                    )
                  : ListView.builder(
                      itemCount: alertsState.length,
                      itemBuilder: (context, index) {
                        return AlertCard(alert: alertsState[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
