import 'package:flutter/material.dart';
import '../components/via_orbit_top_bar.dart';
import 'dashboard_screen.dart';
import 'routes_screen.dart';
import 'alerts_screen.dart';
import 'regions_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void openScreen(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1628),
      appBar: ViaOrbitTopBar(
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Dados sincronizados com ORBITA GRID.')),
              );
            },
            icon: const Icon(Icons.sync),
            tooltip: 'Sincronizar',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Painel principal',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Escolha uma área para visualizar os dados de mobilidade urbana preditiva.',
            style: TextStyle(color: Color(0xFF8BAAB8), fontSize: 14),
          ),
          const SizedBox(height: 20),
          _HomeOption(
            icon: Icons.dashboard_outlined,
            title: 'Dashboard',
            description: 'Resumo da cidade, alertas ativos e rotas críticas.',
            onPressed: () => openScreen(context, const DashboardScreen()),
          ),
          _HomeOption(
            icon: Icons.route_outlined,
            title: 'Rotas',
            description: 'Lista de rotas monitoradas e filtros por risco.',
            onPressed: () => openScreen(context, const RoutesScreen()),
          ),
          _HomeOption(
            icon: Icons.notifications_outlined,
            title: 'Alertas',
            description: 'Alertas de trânsito, clima, acidentes e bloqueios.',
            onPressed: () => openScreen(context, const AlertsScreen()),
          ),
          _HomeOption(
            icon: Icons.map_outlined,
            title: 'Regiões',
            description: 'Regiões monitoradas e previsão de impacto.',
            onPressed: () => openScreen(context, const RegionsScreen()),
          ),
        ],
      ),
    );
  }
}

class _HomeOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onPressed;

  const _HomeOption({
    required this.icon,
    required this.title,
    required this.description,
    required this.onPressed,
  });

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
                children: [
                  Icon(icon, color: const Color(0xFF00D4FF), size: 28),
                  const SizedBox(width: 12),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: const TextStyle(color: Color(0xFF8BAAB8), fontSize: 13),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onPressed,
                  child: const Text('Abrir'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
