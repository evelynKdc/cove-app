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

  VaultCubit({
    required this.getVaultItemsUseCase,
    required this.addPasswordItemUseCase,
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
    // TODO: Emitir estado 'VaultAdding'
    
    final params = AddPasswordItemParams(
      name: name,
      username: username,
      url: url,
      plainTextPassword: plainTextPassword,
    );
    
    final result = await addPasswordItemUseCase(params);

    result.fold(
      (failure) {
        emit(VaultError(message: _mapFailureToMessage(failure)));
        loadVault();
      },
      (newItem) {
        loadVault();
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