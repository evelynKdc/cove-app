import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'generator_state.dart';

class GeneratorCubit extends Cubit<GeneratorState> {
  GeneratorCubit() : super(const GeneratorState());

  static const _lowercaseChars = 'abcdefghijklmnopqrstuvwxyz';
  static const _uppercaseChars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  static const _numberChars = '0123456789';
  static const _symbolChars = r'!@#$%^&*()_+-=[]{}|;:,.<>?';

  /// Actualiza la longitud de la contraseña
  void updateLength(double newLength) {
    emit(state.copyWith(length: newLength.toInt()));
    generatePassword(); // Regenera al cambiar
  }

  /// Actualiza la opción de mayúsculas
  void updateUppercase(bool value) {
    emit(state.copyWith(includeUppercase: value));
    generatePassword(); // Regenera al cambiar
  }

  /// Actualiza la opción de números
  void updateNumbers(bool value) {
    emit(state.copyWith(includeNumbers: value));
    generatePassword(); // Regenera al cambiar
  }

  /// Actualiza la opción de símbolos
  void updateSymbols(bool value) {
    emit(state.copyWith(includeSymbols: value));
    generatePassword(); // Regenera al cambiar
  }

  /// Genera una nueva contraseña basada en el estado actual
  void generatePassword() {
    String chars = _lowercaseChars;
    if (state.includeUppercase) chars += _uppercaseChars;
    if (state.includeNumbers) chars += _numberChars;
    if (state.includeSymbols) chars += _symbolChars;

    final random = Random.secure();
    final password = String.fromCharCodes(
      Iterable.generate(
        state.length,
        (_) => chars.codeUnitAt(random.nextInt(chars.length)),
      ),
    );
    emit(state.copyWith(generatedPassword: password));
  }
}