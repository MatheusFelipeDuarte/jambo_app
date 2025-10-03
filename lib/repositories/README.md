# Repositories

Esta pasta contém repositórios que abstraem o acesso a dados.

## Responsabilidades:
- Abstrair fontes de dados (API, banco local, cache)
- Implementar padrão Repository
- Gerenciar cache e sincronização
- Transformar dados brutos em modelos

## Exemplo de estrutura:
```
repositories/
├── user_repository.dart
├── product_repository.dart
├── order_repository.dart
└── base_repository.dart
```

## Convenções:
- Usar interfaces para abstração
- Implementar cache quando necessário
- Gerenciar estados de rede (online/offline)
- Nome dos arquivos em snake_case terminando com _repository