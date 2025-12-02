import 'package:boveda_app/features/passwords/domain/usecases/delete_password_item.dart';
import 'package:boveda_app/features/passwords/domain/usecases/update_password_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:boveda_app/core/usecases/usecase.dart';
import 'package:boveda_app/features/passwords/domain/usecases/add_password_item.dart';
import 'package:boveda_app/features/passwords/domain/usecases/get_vault_items.dart';
import '../../domain/entities/password_item.dart';
import '../../../../core/error/failure.dart';

part 'vault_state.dart';

class VaultCubit extends Cubit<VaultState> {
  final GetVaultItems getVaultItemsUseCase;
  final AddPasswordItem addPasswordItemUseCase;
  final UpdatePasswordItem updatePasswordItemUseCase;
  final DeletePasswordItem deletePasswordItemUseCase;

  VaultCubit({
    required this.getVaultItemsUseCase,
    required this.addPasswordItemUseCase,
    required this.updatePasswordItemUseCase,
    required this.deletePasswordItemUseCase,
  }) : super(VaultInitial());

  /// Carga la lista de ítems de la bóveda
  Future<void> loadVault() async {
    emit(VaultLoading());
    final result = await getVaultItemsUseCase(NoParams());

    result.fold(
      (failure) => emit(VaultError(message: _mapFailureToMessage(failure))),
      (items) => emit(VaultSuccess(items: items)),
    );
  }

  /// Añade un nuevo ítem y recarga la bóveda
  Future<void> addNewItem({
    required String name,
    required String username,
    required String url,
    required String plainTextPassword,
  }) async {
    final currentState = state;
    if (currentState is! VaultSuccess) return;

    emit(currentState.copyWith(isAdding: true));

    final params = AddPasswordItemParams(
      name: name,
      username: username,
      url: url,
      plainTextPassword: plainTextPassword,
    );

    final result = await addPasswordItemUseCase(params);
    final finalState = this.state;
    if (finalState is! VaultSuccess) return;
    result.fold(
      (failure) {
        emit(VaultError(message: _mapFailureToMessage(failure)));
        emit(finalState.copyWith(isAdding: false));
      },
      (newItem) {
        final updatedList = List<PasswordItem>.from(finalState.items)
          ..add(newItem);
        emit(finalState.copyWith(items: updatedList, isAdding: false));
      },
    );
  }

  Future<void> updateItem({
    required String id,
    required String name,
    required String username,
    required String url,
    required String plainTextPassword,
  }) async {
    final currentState = state;
    if (currentState is! VaultSuccess) return;
    final pendingSet = Set<String>.from(currentState.pendingItems)..add(id);
    emit(currentState.copyWith(pendingItems: pendingSet));

    final params = UpdatePasswordItemParams(
      id: id,
      name: name,
      username: username,
      url: url,
      plainTextPassword: plainTextPassword,
    );
    final result = await updatePasswordItemUseCase(params);

    final finalState = this.state;
    if (finalState is! VaultSuccess) return;

    result.fold(
      (failure) {
        emit(VaultError(message: _mapFailureToMessage(failure)));
        final updatedPending = Set<String>.from(finalState.pendingItems)
          ..remove(id);
        emit(finalState.copyWith(pendingItems: updatedPending));
      },
      (updatedItem) {
        final updatedList = finalState.items.map((item) {
          return item.id == updatedItem.id ? updatedItem : item;
        }).toList();
        final updatedPending = Set<String>.from(finalState.pendingItems)
          ..remove(id);
        emit(VaultSuccess(items: updatedList, pendingItems: updatedPending));
      },
    );
  }

  Future<void> deleteItem(String id) async {
    final currentState = state;
    if (currentState is! VaultSuccess) return;

    final pendingSet = Set<String>.from(currentState.pendingItems)..add(id);
    emit(currentState.copyWith(pendingItems: pendingSet));

    final params = DeletePasswordItemParams(id: id);
    final result = await deletePasswordItemUseCase(params);

    final finalState = this.state;
    if (finalState is! VaultSuccess) return;

    result.fold(
      (failure) {
        emit(VaultError(message: _mapFailureToMessage(failure)));
        final updatedPending = Set<String>.from(finalState.pendingItems)
          ..remove(id);
        emit(finalState.copyWith(pendingItems: updatedPending));
      },
      (_) {
        final updatedList = finalState.items
            .where((item) => item.id != id)
            .toList();
        final updatedPending = Set<String>.from(finalState.pendingItems)
          ..remove(id);
        emit(VaultSuccess(items: updatedList, pendingItems: updatedPending));
      },
    );
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return failure.message;
      case CacheFailure:
        return failure.message;
      case NetworkFailure:
        return 'Sin conexión a internet.';
      default:
        return 'Error inesperado.';
    }
  }
}
