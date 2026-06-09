import 'package:flutter/material.dart';
import '../components/app_logo.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  int currentPage = 0;

  final List<_IntroPage> pages = const [
    _IntroPage(
      icon: Icons.satellite_alt,
      title: 'ViaOrbit',
      description:
          'Navegação preditiva urbana com dados simulados do ORBITA GRID para consultar rotas, alertas e regiões monitoradas.',
    ),
    _IntroPage(
      icon: Icons.satellite_alt,
      title: 'Inteligência Orbital',
      description:
          'O ViaOrbit simula o monitoramento de rotas e regiões usando dados do ORBITA GRID.',
    ),
    _IntroPage(
      icon: Icons.route_outlined,
      title: 'Rotas Preditivas',
      description:
          'O app mostra rotas, risco de congestionamento, estabilidade e recomendações de deslocamento.',
    ),
    _IntroPage(
      icon: Icons.warning_amber_rounded,
      title: 'Alertas Antecipados',
      description:
          'O usuário pode visualizar alertas de alagamento, acidente, bloqueio, clima e congestionamento.',
    ),
  ];

  void nextPage() {
    if (currentPage < pages.length - 1) {
      setState(() {
        currentPage++;
      });
    } else {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  void previousPage() {
    if (currentPage > 0) {
      setState(() {
        currentPage--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final page = pages[currentPage];
    final isLastPage = currentPage == pages.length - 1;

    return Scaffold(
      backgroundColor: const Color(0xFF0A1628),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const AppLogo(fontSize: 22),
              const SizedBox(height: 36),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(page.icon, color: const Color(0xFF00D4FF), size: 96),
                    const SizedBox(height: 32),
                    Text(
                      page.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      page.description,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFF8BAAB8),
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Etapa ${currentPage + 1} de ${pages.length}',
                      style: const TextStyle(color: Color(0xFF8BAAB8)),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  if (currentPage > 0)
                    Expanded(
                      child: ElevatedButton(
                        onPressed: previousPage,
                        child: const Text('Voltar'),
                      ),
                    ),
                  if (currentPage > 0) const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: nextPage,
                      child: Text(isLastPage ? 'Começar' : 'Próximo'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IntroPage {
  final IconData icon;
  final String title;
  final String description;

  const _IntroPage({
    required this.icon,
    required this.title,
    required this.description,
  });
}
