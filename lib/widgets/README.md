# Widgets

Esta pasta contém widgets reutilizáveis da aplicação.

## Responsabilidades:
- Componentes UI reutilizáveis
- Widgets customizados
- Elementos visuais específicos da aplicação

## Estrutura:
```
widgets/
├── common/         # Widgets comuns (botões, inputs, etc.)
│   ├── custom_button.dart
│   ├── custom_text_field.dart
│   └── loading_widget.dart
└── custom/         # Widgets específicos da aplicação
    ├── user_card.dart
    └── product_tile.dart
```

## Convenções:
- Sempre StatelessWidget quando possível
- Parametrizáveis e configuráveis
- Documentar propriedades obrigatórias
- Nome dos arquivos em snake_case