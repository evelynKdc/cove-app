part of 'vault_cubit.dart';

abstract class VaultState extends Equatable {
  const VaultState();

  @override
  List<Object> get props => [];
}

// Estado inicial, la página está vacía
class VaultInitial extends VaultState {}

// Cargando la lista de ítems
class VaultLoading extends VaultState {}

// Éxito, tenemos la lista de ítems
class VaultSuccess extends VaultState {
  final List<PasswordItem> items;
  const VaultSuccess({required this.items});

  @override
  List<Object> get props => [items];
}

// Error al cargar o guardar
class VaultError extends VaultState {
  final String message;
  const VaultError({required this.message});

  @override
  List<Object> get props => [message];
}