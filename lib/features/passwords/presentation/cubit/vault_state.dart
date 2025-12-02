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
  
  final Set<String> pendingItems;
  final bool isAdding;

  const VaultSuccess({
    required this.items,
    this.pendingItems = const {},
    this.isAdding = false,
  });

  VaultSuccess copyWith({
    List<PasswordItem>? items,
    Set<String>? pendingItems,
    bool? isAdding,
  }) {
    return VaultSuccess(
      items: items ?? this.items,
      pendingItems: pendingItems ?? this.pendingItems,
      isAdding: isAdding ?? this.isAdding,
    );
  }

  @override
  List<Object> get props => [items, pendingItems, isAdding];
}

// Error al cargar o guardar
class VaultError extends VaultState {
  final String message;
  const VaultError({required this.message});

  @override
  List<Object> get props => [message];
}