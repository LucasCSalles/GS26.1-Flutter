import 'package:flutter/material.dart';
import '../../model/route_model.dart';
import '../../repository/route_repository.dart';
import '../components/route_card.dart';
import '../components/via_orbit_top_bar.dart';
import 'route_detail_screen.dart';

class RoutesScreen extends StatefulWidget {
  const RoutesScreen({super.key});

  @override
  State<RoutesScreen> createState() => _RoutesScreenState();
}

class _RoutesScreenState extends State<RoutesScreen> {
  late List<RouteModel> routesState;
  late List<String> filtersState;
  String selectedFilter = 'Todas';

  @override
  void initState() {
    super.initState();
    routesState = getAllRoutes();
    filtersState = ['Todas', 'Baixo', 'Médio', 'Alto', 'Crítico'];
  }

  void applyFilter(String filter) {
    setState(() {
      selectedFilter = filter;

      if (filter == 'Todas') {
        routesState = getAllRoutes();
      } else {
        routesState = getRoutesByRisk(filter);
      }
    });
  }

  void openDetails(RouteModel route) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RouteDetailScreen(route: route),
      ),
    );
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
              'Rotas monitoradas',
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
              '${routesState.length} rota(s) encontrada(s)',
              style: const TextStyle(color: Color(0xFF8BAAB8), fontSize: 13),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: routesState.isEmpty
                  ? const Center(
                      child: Text(
                        'Nenhuma rota encontrada para este filtro.',
                        style: TextStyle(color: Color(0xFF8BAAB8)),
                      ),
                    )
                  : ListView.builder(
                      itemCount: routesState.length,
                      itemBuilder: (context, index) {
                        final route = routesState[index];
                        return RouteCard(
                          route: route,
                          onViewDetails: openDetails,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
