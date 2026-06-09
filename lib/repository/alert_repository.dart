import '../model/alert_model.dart';

const _alerts = [
  AlertModel(
    id: 'a1',
    title: 'Risco de Colapso — Zona Norte',
    description:
        'Satélite ORBITA-3 identificou chuva intensa, alto fluxo de caminhões e risco de congestionamento severo.',
    type: 'Congestionamento',
    severity: 'Crítico',
    region: 'Zona Norte',
    timeAgo: 'há 3 min',
  ),
  AlertModel(
    id: 'a2',
    title: 'Alagamento Detectado — Bandeirantes',
    description:
        'Acúmulo de água identificado no km 12. Faixa da direita comprometida.',
    type: 'Alagamento',
    severity: 'Perigo',
    region: 'Zona Sul',
    timeAgo: 'há 7 min',
  ),
  AlertModel(
    id: 'a3',
    title: 'Acidente — Radial Leste km 18',
    description:
        'Colisão envolvendo veículos e bloqueio parcial da faixa central.',
    type: 'Acidente',
    severity: 'Perigo',
    region: 'Zona Leste',
    timeAgo: 'há 12 min',
  ),
  AlertModel(
    id: 'a4',
    title: 'Alerta Climático — Grande SP',
    description:
        'Sistema de chuvas se deslocando para a região metropolitana.',
    type: 'Climático',
    severity: 'Atenção',
    region: 'Grande SP',
    timeAgo: 'há 15 min',
  ),
  AlertModel(
    id: 'a5',
    title: 'Bloqueio Preventivo — Pinheirinho',
    description:
        'Bloqueio preventivo ativado após previsão de risco no ORBITA GRID.',
    type: 'Bloqueio',
    severity: 'Info',
    region: 'Grande SP Sul',
    timeAgo: 'há 20 min',
  ),
  AlertModel(
    id: 'a6',
    title: 'Congestionamento Severo — Marginal Pinheiros',
    description:
        'Velocidade média de 8 km/h registrada em trecho monitorado.',
    type: 'Congestionamento',
    severity: 'Perigo',
    region: 'Zona Oeste',
    timeAgo: 'há 25 min',
  ),
  AlertModel(
    id: 'a7',
    title: 'Neblina Densa — Anhanguera',
    description:
        'Visibilidade reduzida. Velocidade máxima reduzida em trecho monitorado.',
    type: 'Climático',
    severity: 'Atenção',
    region: 'Grande SP Noroeste',
    timeAgo: 'há 31 min',
  ),
  AlertModel(
    id: 'a8',
    title: 'Normalização — Ponte das Bandeiras',
    description:
        'Situação anterior de bloqueio resolvida. Tráfego fluindo normalmente.',
    type: 'Congestionamento',
    severity: 'Info',
    region: 'Centro',
    timeAgo: 'há 45 min',
    isActive: false,
  ),
];

List<AlertModel> getAllAlerts() {
  final result = <AlertModel>[];

  for (final alert in _alerts) {
    result.add(alert);
  }

  return result;
}

List<AlertModel> getAlertsByType(String type) {
  final result = <AlertModel>[];

  for (final alert in _alerts) {
    if (alert.type == type) {
      result.add(alert);
    }
  }

  return result;
}
