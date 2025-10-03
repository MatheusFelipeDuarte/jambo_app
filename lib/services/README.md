# Services

Esta pasta contém serviços que encapsulam lógicas específicas da aplicação.

## Responsabilidades:
- Implementar regras de negócio
- Comunicação com APIs externas
- Processamento de dados
- Serviços utilitários (autenticação, notificações, etc.)

## Exemplo de estrutura:
```
services/
├── auth_service.dart
├── api_service.dart
├── notification_service.dart
├── storage_service.dart
└── location_service.dart
```

## Convenções:
- Usar padrão Singleton quando necessário
- Implementar interfaces para facilitar testes
- Gerenciar exceções adequadamente
- Nome dos arquivos em snake_case terminando com _service