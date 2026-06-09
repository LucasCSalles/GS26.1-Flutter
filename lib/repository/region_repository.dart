import '../model/region_model.dart';

const _regions = [
  RegionModel(
    id: 'reg1',
    name: 'Zona Norte',
    riskLevel: 'Crítico',
    riskPercentage: 74,
    congestionLevel: 88,
    activeFactors: ['Chuva intensa', 'Pico convergindo', 'Caminhões acima do normal'],
    prediction: 'Colapso previsto em 28 minutos. Ação imediata recomendada.',
    minutesToImpact: 28,
    monitoredRoutes: 12,
    activeAlerts: 3,
  ),
  RegionModel(
    id: 'reg2',
    name: 'Zona Leste',
    riskLevel: 'Alto',
    riskPercentage: 68,
    congestionLevel: 75,
    activeFactors: ['Acidente ativo', 'Saída de escolas', 'Obras km 18'],
    prediction: 'Congestionamento severo em expansão. Monitoramento intensificado.',
    minutesToImpact: 15,
    monitoredRoutes: 9,
    activeAlerts: 4,
  ),
  RegionModel(
    id: 'reg3',
    name: 'Zona Sul',
    riskLevel: 'Alto',
    riskPercentage: 61,
    congestionLevel: 65,
    activeFactors: ['Alagamento parcial', 'Chuva acumulada', 'Desvio de caminhões'],
    prediction: 'Risco de fechamento de via em 35 min por alagamento.',
    minutesToImpact: 35,
    monitoredRoutes: 8,
    activeAlerts: 2,
  ),
  RegionModel(
    id: 'reg4',
    name: 'Centro',
    riskLevel: 'Médio',
    riskPercentage: 45,
    congestionLevel: 52,
    activeFactors: ['Evento cultural MASP', 'Semáforo com falha'],
    prediction: 'Situação moderada. Atenção nos próximos 20 min.',
    minutesToImpact: 20,
    monitoredRoutes: 15,
    activeAlerts: 1,
  ),
  RegionModel(
    id: 'reg5',
    name: 'Zona Oeste',
    riskLevel: 'Baixo',
    riskPercentage: 22,
    congestionLevel: 30,
    activeFactors: ['Volume leve', 'Fluxo abaixo da média'],
    prediction: 'Região estável. Sem risco crítico previsto.',
    minutesToImpact: 0,
    monitoredRoutes: 11,
    activeAlerts: 1,
  ),
];

List<RegionModel> getAllRegions() {
  final result = <RegionModel>[];

  for (final region in _regions) {
    result.add(region);
  }

  return result;
}
