import '../model/route_model.dart';

const _routes = [
  RouteModel(
    id: 'r1',
    name: 'Marginal Tietê',
    origin: 'Lapa',
    destination: 'Guarulhos',
    estimatedMinutes: 42,
    congestionProbability: 78,
    stabilityRating: 22,
    riskLevel: 'Crítico',
    region: 'Zona Norte',
    riskFactors: [
      'Chuva forte prevista em 15 min',
      'Horário de pico convergindo',
      'Alto fluxo de caminhões',
      'Histórico crítico neste horário',
    ],
    recommendation:
        'Evitar esta rota. Use a Via Dutra como alternativa nos próximos minutos.',
    alternativeName: 'Via Dutra',
    alternativeMinutes: 58,
    alternativeProbability: 14,
  ),
  RouteModel(
    id: 'r2',
    name: 'Av. Paulista',
    origin: 'Consolação',
    destination: 'Paraíso',
    estimatedMinutes: 18,
    congestionProbability: 45,
    stabilityRating: 62,
    riskLevel: 'Médio',
    region: 'Centro',
    riskFactors: [
      'Volume de pedestres elevado',
      'Evento cultural no MASP',
      'Semáforo com falha técnica',
    ],
    recommendation:
        'Rota utilizável. Monitore a região nos próximos minutos.',
    alternativeName: 'Av. 9 de Julho',
    alternativeMinutes: 23,
    alternativeProbability: 18,
  ),
  RouteModel(
    id: 'r3',
    name: 'Rodoanel Mário Covas',
    origin: 'Embu das Artes',
    destination: 'São Bernardo',
    estimatedMinutes: 35,
    congestionProbability: 12,
    stabilityRating: 91,
    riskLevel: 'Baixo',
    region: 'Grande SP Sul',
    riskFactors: ['Fluxo dentro do padrão histórico'],
    recommendation:
        'Rota estável. Recomendada para logística pesada nos próximos 60 min.',
  ),
  RouteModel(
    id: 'r4',
    name: 'Av. dos Bandeirantes',
    origin: 'Interlagos',
    destination: 'Moema',
    estimatedMinutes: 28,
    congestionProbability: 67,
    stabilityRating: 38,
    riskLevel: 'Alto',
    region: 'Zona Sul',
    riskFactors: [
      'Alagamento em ponto crítico',
      'Desvio de caminhões na área',
      'Chuva acumulada nas últimas 2h',
    ],
    recommendation:
        'Rota com alto risco. Use uma alternativa caso precise sair agora.',
    alternativeName: 'Av. República do Líbano',
    alternativeMinutes: 36,
    alternativeProbability: 21,
  ),
  RouteModel(
    id: 'r5',
    name: 'Corredor Radial Leste',
    origin: 'Itaquera',
    destination: 'Centro',
    estimatedMinutes: 55,
    congestionProbability: 82,
    stabilityRating: 15,
    riskLevel: 'Crítico',
    region: 'Zona Leste',
    riskFactors: [
      'Acidente com bloqueio parcial',
      'Obras não sinalizadas',
      'Alto volume de ônibus',
      'Horário de saída de escolas',
    ],
    recommendation:
        'Rota crítica. Use metrô Linha 3 ou Av. Aricanduva se possível.',
    alternativeName: 'Av. Aricanduva',
    alternativeMinutes: 48,
    alternativeProbability: 31,
  ),
  RouteModel(
    id: 'r6',
    name: 'Av. Sumaré',
    origin: 'Perdizes',
    destination: 'Pinheiros',
    estimatedMinutes: 14,
    congestionProbability: 22,
    stabilityRating: 85,
    riskLevel: 'Baixo',
    region: 'Zona Oeste',
    riskFactors: ['Volume leve, abaixo da média histórica'],
    recommendation: 'Rota livre. Boa opção para os próximos minutos.',
  ),
];

List<RouteModel> getAllRoutes() {
  final result = <RouteModel>[];

  for (final route in _routes) {
    result.add(route);
  }

  return result;
}

List<RouteModel> getRoutesByRisk(String riskLevel) {
  final result = <RouteModel>[];

  for (final route in _routes) {
    if (route.riskLevel == riskLevel) {
      result.add(route);
    }
  }

  return result;
}
