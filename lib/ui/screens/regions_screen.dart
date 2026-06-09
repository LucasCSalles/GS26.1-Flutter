import 'package:flutter/material.dart';
import '../../model/region_model.dart';
import '../../repository/region_repository.dart';
import '../components/region_card.dart';
import '../components/via_orbit_top_bar.dart';

class RegionsScreen extends StatefulWidget {
  const RegionsScreen({super.key});

  @override
  State<RegionsScreen> createState() => _RegionsScreenState();
}

class _RegionsScreenState extends State<RegionsScreen> {
  late List<RegionModel> regionsState;

  @override
  void initState() {
    super.initState();
    regionsState = getAllRegions();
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
              'Regiões monitoradas',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Monitoramento satelital ativo em tempo real.',
              style: TextStyle(color: Color(0xFF8BAAB8), fontSize: 13),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: regionsState.length,
                itemBuilder: (context, index) {
                  return RegionCard(region: regionsState[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
