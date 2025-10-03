class Validators {
  // Construtor privado para evitar instanciação
  Validators._();
  
  /// Valida se o campo não está vazio
  static String? required(String? value, [String? fieldName]) {
    if (value == null || value.trim().isEmpty) {
      return '${fieldName ?? 'Campo'} é obrigatório';
    }
    return null;
  }
  
  /// Valida email
  static String? email(String? value) {
    if (value == null || value.isEmpty) return null;
    
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Email inválido';
    }
    return null;
  }
  
  /// Valida senha com critérios mínimos
  static String? password(String? value, {int minLength = 6}) {
    if (value == null || value.isEmpty) return null;
    
    if (value.length < minLength) {
      return 'Senha deve ter pelo menos $minLength caracteres';
    }
    return null;
  }
  
  /// Valida CPF
  static String? cpf(String? value) {
    if (value == null || value.isEmpty) return null;
    
    final cpf = value.replaceAll(RegExp(r'[^0-9]'), '');
    
    if (cpf.length != 11) {
      return 'CPF deve ter 11 dígitos';
    }
    
    // Verifica se todos os dígitos são iguais
    if (RegExp(r'^(\d)\1*$').hasMatch(cpf)) {
      return 'CPF inválido';
    }
    
    return null;
  }
  
  /// Valida telefone brasileiro
  static String? phone(String? value) {
    if (value == null || value.isEmpty) return null;
    
    final phone = value.replaceAll(RegExp(r'[^0-9]'), '');
    
    if (phone.length < 10 || phone.length > 11) {
      return 'Telefone inválido';
    }
    
    return null;
  }
  
  /// Combina múltiplos validadores
  static String? combine(String? value, List<String? Function(String?)> validators) {
    for (final validator in validators) {
      final result = validator(value);
      if (result != null) return result;
    }
    return null;
  }
}