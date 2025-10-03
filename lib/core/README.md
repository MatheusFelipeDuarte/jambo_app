# Core

Esta pasta contém funcionalidades centrais e base da aplicação.

## Responsabilidades:
- Configurações base
- Classes abstratas
- Extensões
- Gerenciamento de rede e banco de dados
- Tratamento de erros

## Estrutura:
```
core/
├── network/        # Configurações de rede
│   ├── api_client.dart
│   ├── network_info.dart
│   └── interceptors.dart
├── database/       # Configurações de banco local
│   ├── database_helper.dart
│   └── app_database.dart
├── errors/         # Classes de erro personalizadas
│   ├── failures.dart
│   └── exceptions.dart
└── extensions/     # Extensões para classes existentes
    ├── string_extensions.dart
    └── date_extensions.dart
```

## Convenções:
- Funcionalidades essenciais para toda aplicação
- Bem testadas
- Documentadas
- Reutilizáveis