# Models

Esta pasta contém todas as classes de modelo (entidades) da aplicação.

## Responsabilidades:
- Definir estruturas de dados
- Representar entidades do domínio
- Mapear dados de APIs ou banco de dados
- Validações básicas de dados

## Exemplo de estrutura:
```
models/
├── enums/           # Enums de domínio (próprios do negócio)
│   └── character_class.dart
├── user.dart
├── product.dart
├── order.dart
└── base_model.dart
```

## Convenções:
- Nome dos arquivos em snake_case
- Classes em PascalCase
- Implementar métodos `toJson()` e `fromJson()`
- Usar bibliotecas como `json_annotation` para serialização

## Onde ficam os enums?
- Enums de domínio (regras/entidades do negócio): coloque em `lib/models/enums/`.
	- Ex.: `CharacterClass`, `OrderStatus`, `UserRole` (se forem conceitos do domínio)
- Enums transversais/infra (não pertencem ao domínio): coloque em `lib/core/enums/`.
	- Ex.: `AppEnvironment`, `ThemeMode`, `LogLevel`

Motivação: manter o domínio isolado dentro de `models`, e itens de infraestrutura em `core` para favorecer organização e reuso.