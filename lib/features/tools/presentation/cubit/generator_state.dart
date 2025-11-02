part of 'generator_cubit.dart';

class GeneratorState extends Equatable {
  // --- Opciones de Configuración ---
  final int length;
  final bool includeUppercase;
  final bool includeNumbers;
  final bool includeSymbols;

  // --- El Resultado ---
  final String generatedPassword;

  const GeneratorState({
    this.length = 16,
    this.includeUppercase = true,
    this.includeNumbers = true,
    this.includeSymbols = true,
    this.generatedPassword = '',
  });

  GeneratorState copyWith({
    int? length,
    bool? includeUppercase,
    bool? includeNumbers,
    bool? includeSymbols,
    String? generatedPassword,
  }) {
    return GeneratorState(
      length: length ?? this.length,
      includeUppercase: includeUppercase ?? this.includeUppercase,
      includeNumbers: includeNumbers ?? this.includeNumbers,
      includeSymbols: includeSymbols ?? this.includeSymbols,
      generatedPassword: generatedPassword ?? this.generatedPassword,
    );
  }

  @override
  List<Object> get props => [
        length,
        includeUppercase,
        includeNumbers,
        includeSymbols,
        generatedPassword,
      ];
}