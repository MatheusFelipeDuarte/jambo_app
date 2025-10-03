# ViewModels

Esta pasta contém todos os ViewModels da aplicação seguindo o padrão MVVM.

## Responsabilidades:
- Gerenciar estado da interface
- Processar lógica de negócio
- Comunicar com Services e Repositories
- Notificar Views sobre mudanças de estado

## Exemplo de estrutura:
```
viewmodels/
├── home_viewmodel.dart
├── login_viewmodel.dart
├── profile_viewmodel.dart
└── base_viewmodel.dart
```

## Convenções:
- Estender ChangeNotifier para notificação de mudanças
- Usar async/await para operações assíncronas
- Implementar loading states
- Gerenciar erros adequadamente
- Nome dos arquivos em snake_case terminando com _viewmodel