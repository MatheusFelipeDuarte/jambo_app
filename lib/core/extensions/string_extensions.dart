extension StringExtensions on String {
  /// Capitaliza a primeira letra da string
  String get capitalize {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }
  
  /// Capitaliza a primeira letra de cada palavra
  String get capitalizeWords {
    if (isEmpty) return this;
    return split(' ').map((word) => word.capitalize).join(' ');
  }
  
  /// Remove espaços extras e quebras de linha
  String get clean {
    return replaceAll(RegExp(r'\s+'), ' ').trim();
  }
  
  /// Verifica se a string é um email válido
  bool get isValidEmail {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);
  }
  
  /// Verifica se a string é um CPF válido (formato básico)
  bool get isValidCPF {
    final cpf = replaceAll(RegExp(r'[^0-9]'), '');
    return cpf.length == 11 && RegExp(r'^[0-9]{11}$').hasMatch(cpf);
  }
  
  /// Formata string como CPF
  String get formatCPF {
    final cpf = replaceAll(RegExp(r'[^0-9]'), '');
    if (cpf.length != 11) return this;
    return '${cpf.substring(0, 3)}.${cpf.substring(3, 6)}.${cpf.substring(6, 9)}-${cpf.substring(9)}';
  }
}