# Views

Esta pasta contém todas as telas e páginas da aplicação.

## Responsabilidades:
- Definir a interface do usuário
- Exibir dados fornecidos pelos ViewModels
- Capturar eventos do usuário
- Navegar entre telas

## Estrutura:
```
views/
├── screens/         # Telas principais da aplicação
│   ├── home_screen.dart
│   ├── login_screen.dart
│   └── profile_screen.dart
└── pages/          # Páginas ou subcomponentes de telas
    ├── home_page.dart
    └── settings_page.dart
```

## Convenções:
- Usar StatelessWidget sempre que possível
- Manter lógica de negócio nos ViewModels
- Usar Provider/ChangeNotifier para state management
- Nome dos arquivos em snake_case terminando com _screen ou _page