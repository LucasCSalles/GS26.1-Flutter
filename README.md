# ViaOrbit

ViaOrbit é um aplicativo Flutter desenvolvido para a Global Solution com o tema de mobilidade urbana preditiva. A proposta do app é simular um sistema conectado ao ORBITA GRID, capaz de apresentar rotas, alertas e regiões monitoradas a partir de dados mockados.

O aplicativo não utiliza API externa nem banco de dados. Todas as informações são listas locais criadas dentro dos repositórios do projeto.

## Objetivo do app

Ajudar usuários a visualizar riscos urbanos relacionados ao trânsito, como congestionamentos, alagamentos, acidentes, bloqueios e instabilidades em regiões monitoradas.

O app mostra:

- status geral da cidade;
- rotas monitoradas;
- detalhes de risco de cada rota;
- alertas urbanos ativos;
- regiões com nível de risco;
- recomendações de deslocamento.

## Tecnologias utilizadas

- Flutter
- Dart
- Material Design
- Listas mockadas
- Navegação entre telas com Navigator
- StatefulWidget e setState para atualização de estado

## Estrutura do projeto

```text
lib/
├── main.dart
├── model/
│   ├── alert_model.dart
│   ├── region_model.dart
│   └── route_model.dart
├── repository/
│   ├── alert_repository.dart
│   ├── region_repository.dart
│   └── route_repository.dart
└── ui/
    ├── components/
    │   ├── alert_card.dart
    │   ├── app_logo.dart
    │   ├── region_card.dart
    │   ├── risk_badge.dart
    │   ├── route_card.dart
    │   └── via_orbit_top_bar.dart
    └── screens/
        ├── alerts_screen.dart
        ├── dashboard_screen.dart
        ├── home_screen.dart
        ├── intro_screen.dart
        ├── regions_screen.dart
        ├── route_detail_screen.dart
        ├── routes_screen.dart
        └── splash_screen.dart
```

## Fluxo de telas

### 1. Splash Screen

Tela inicial do aplicativo. Mostra apenas a logo estática do app por aproximadamente 3 segundos e depois avança automaticamente para a tela de introdução.

Fluxo:

```text
SplashScreen → IntroScreen
```

### 2. Intro Screen

Tela de introdução com explicação do aplicativo. Ela possui quatro etapas, cada uma com ícone, título e descrição. A primeira etapa representa a splash antiga, apresentando o nome do app e sua proposta. Depois dela, o usuário continua pelas etapas explicativas sobre inteligência orbital, rotas preditivas e alertas antecipados.

O usuário pode avançar, voltar ou iniciar o app.

Fluxo:

```text
IntroScreen etapa 1: apresentação do ViaOrbit
IntroScreen etapa 2: inteligência orbital
IntroScreen etapa 3: rotas preditivas
IntroScreen etapa 4: alertas antecipados
IntroScreen → HomeScreen
```

### 3. Home Screen

Tela de menu principal. Apresenta a proposta do aplicativo e quatro opções principais de navegação:

- Dashboard
- Rotas
- Alertas
- Regiões

Fluxo:

```text
HomeScreen → DashboardScreen
HomeScreen → RoutesScreen
HomeScreen → AlertsScreen
HomeScreen → RegionsScreen
```

### 4. Dashboard Screen

Mostra um resumo da cidade com número de rotas monitoradas, alertas ativos e rotas críticas. Também exibe alguns alertas recentes e botões de navegação para outras áreas do app.

### 5. Routes Screen

Exibe uma lista de rotas mockadas. O usuário pode filtrar as rotas por nível de risco:

- Todas
- Baixo
- Médio
- Alto
- Crítico

Cada rota possui um botão para abrir a tela de detalhes.

Fluxo:

```text
RoutesScreen → RouteDetailScreen
```

### 6. Route Detail Screen

Mostra os detalhes de uma rota selecionada, incluindo origem, destino, tempo estimado, probabilidade de congestionamento, estabilidade, fatores de risco, recomendação e rota alternativa quando existir.

### 7. Alerts Screen

Exibe alertas urbanos mockados. O usuário pode filtrar os alertas por tipo:

- Todos
- Congestionamento
- Alagamento
- Acidente
- Bloqueio
- Climático

### 8. Regions Screen

Mostra regiões monitoradas pelo sistema, com dados de risco, fluxo, alertas ativos, rotas monitoradas e previsão de impacto.

## Dados mockados

O projeto usa dados locais dentro dos arquivos de repositório:

- `route_repository.dart`: lista de rotas monitoradas;
- `alert_repository.dart`: lista de alertas urbanos;
- `region_repository.dart`: lista de regiões monitoradas.

Esses dados são relacionados ao tema da solução e simulam informações que poderiam vir de um sistema real de monitoramento urbano.

## Interações do usuário

O aplicativo possui as seguintes interações funcionais:

- avançar e voltar na introdução;
- navegar entre as telas principais;
- filtrar rotas por nível de risco;
- filtrar alertas por tipo;
- selecionar uma rota para ver detalhes;
- exibir mensagens com SnackBar em ações simuladas.

## Como executar o projeto

1. Baixe ou clone o projeto.
2. Abra a pasta no VS Code ou Android Studio.
3. Execute o comando:

```bash
flutter pub get
```

4. Rode o aplicativo:

```bash
flutter run
```

## Observações

Este projeto foi refatorado para usar apenas recursos básicos trabalhados em aula, como:

- `MaterialApp`
- `Scaffold`
- `AppBar`
- `Column`
- `Row`
- `Card`
- `ListView`
- `ElevatedButton`
- `IconButton`
- `StatelessWidget`
- `StatefulWidget`
- `initState`
- `setState`
- `Navigator`
- modelos e repositórios mockados

Não foram utilizados Firebase, API externa, banco de dados, Provider, Riverpod, animações, PageView, BottomNavigationBar ou pacotes externos além do padrão do Flutter. A Splash usa apenas uma espera simples de 3 segundos para abrir a introdução automaticamente.
