# Escalas e Harmonia

Aplicativo para macOS que exibe escalas musicais, triades e modos gregos de forma visual e interativa.

Selecione uma tonica e veja instantaneamente todas as notas de cada escala na sequencia cromatica, com cores distintas por grau e formulas de intervalos.

## Funcionalidades

- **Escalas principais**: Maior, Menor natural, Pentatonica maior, Pentatonica menor, Triade maior, Triade menor
- **Modos gregos**: Jonio, Dorico, Frigio, Lidio, Mixolidio, Eolio, Locrio
- **Selecao de tonica**: Todas as 12 notas cromaticas
- **Visao cromatica**: Panorama das 12 notas com destaque visual dos graus ativos
- **Formulas de intervalos**: Exibe a formula em graus (1 - 2M - 3m - 4J...) e em tons/semitons (T - T - ST...)
- **Cores por grau**: Cada grau (tonica, 2a, 3a, 4a, 5a, 6a, 7a) tem cor propria, com variacao de tom para alteracoes (maior/menor/justo/aumentado/diminuto)
- **Legenda interativa**: Identifica rapidamente o papel de cada nota

## Requisitos

- macOS 13 (Ventura) ou superior

## Como compilar

Este e um projeto Swift Package Manager:

1. Abra o **Xcode**
2. **File > Open...** e selecione o arquivo **`Package.swift`**
3. Selecione **My Mac** como destino
4. **Cmd+R** para compilar e rodar

Ou via terminal:

```bash
swift build -c release
.build/release/EscalasHarmonicas
```

## Estrutura

```
Sources/EscalasHarmonicas/
├── EscalasHarmonicasApp.swift     — Ponto de entrada
├── Models/
│   ├── Scale.swift                — Definicoes de escalas e modos gregos
│   ├── Note.swift                 — Notas cromaticas
│   ├── DegreeRole.swift           — Funcao harmonica de cada grau
│   ├── ChromaticStep.swift        — Representacao cromatica
│   └── ColorShade.swift           — Sistema de cores por grau
└── Views/
    ├── ContentView.swift          — Tela principal com seletor de tonica
    ├── ScaleCardView.swift        — Card de cada escala
    ├── ChromaticOverviewView.swift — Visao geral cromatica
    └── LegendView.swift           — Legenda de cores
```

## Tecnologias

- Swift / SwiftUI
- Swift Package Manager

## Creditos

Feito via vibecoding no Claude e revisado por Felipe Durante.
