import 'package:boveda_app/features/passwords/dto/update_password_item_dto.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/security/encryption_service.dart';
import '../../domain/entities/password_item.dart';
import '../../domain/repositories/passwords_repository.dart';
import '../../dto/create_password_item_dto.dart';
import '../datasources/passwords_remote_data_source.dart';

class PasswordsRepositoryImpl implements PasswordsRepository {
  final PasswordsRemoteDataSource remoteDataSource;
  final EncryptionService encryptionService;
  final FlutterSecureStorage secureStorage;

  PasswordsRepositoryImpl({
    required this.remoteDataSource,
    required this.encryptionService,
    required this.secureStorage,
  });

  /// Obtiene la contraseña maestra guardada
  Future<String> _getMasterPassword() async {
    final username = await secureStorage.read(key: 'current_username');
    if (username == null) {
      throw CacheException(
        message: 'No se encontró ningún usuario (username nulo)',
      );
    }

    final pass = await secureStorage.read(key: 'master_password_$username');
    if (pass == null) {
      throw CacheException(message: 'Contraseña maestra no encontrada');
    }
    return pass;
  }

  @override
  Future<Either<Failure, List<PasswordItem>>> getVaultItems() async {
    try {
      final items = await remoteDataSource.getVaultItems();
      return Right(items);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, PasswordItem>> addPasswordItem({
    required String name,
    required String username,
    required String url,
    required String plainTextPassword,
  }) async {
    try {
      final masterPassword = await _getMasterPassword();

      final encryptedData = await encryptionService.encrypt(
        plainTextPassword,
        masterPassword,
      );

      final createDto = CreatePasswordItemDto(
        name: name,
        username: username,
        url: url,
        encryptedData: encryptedData,
      );

      final newItem = await remoteDataSource.createPasswordItem(createDto);
      return Right(newItem);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Error de cifrado inesperado'));
    }
  }

  @override
  Future<Either<Failure, String>> decryptPassword(PasswordItem item) async {
    try {
      final masterPassword = await _getMasterPassword();

      final decryptedPassword = await encryptionService.decrypt(
        item.encryptedData,
        masterPassword,
      );

      return Right(decryptedPassword);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(
        ServerFailure(message: 'Error al descifrar. Contraseña incorrecta.'),
      );
    }
  }

  @override
  Future<Either<Failure, PasswordItem>> updatePasswordItem({
    required String id,
    String? name,
    String? username,
    String? url,
    String? plainTextPassword,
  }) async {
    try {
      String? encryptedData;
      // Si el usuario proveyó una *nueva* contraseña, la ciframos.
      if (plainTextPassword != null && plainTextPassword.isNotEmpty) {
        final masterPassword = await _getMasterPassword();
        encryptedData = await encryptionService.encrypt(
          plainTextPassword,
          masterPassword,
        );
      }

      // Creamos el DTO de actualización
      final updateDto = UpdatePasswordItemDto(
        name: name,
        username: username,
        url: url,
        encryptedData: encryptedData, // Será nulo si no se cambió la contraseña
      );

      final updatedItem = await remoteDataSource.updatePasswordItem(id, updateDto);
      return Right(updatedItem);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Error de cifrado inesperado'));
    }
  }

  @override
  Future<Either<Failure, void>> deletePasswordItem(String id) async {
    try {
      // Simplemente pasa la llamada al data source
      await remoteDataSource.deletePasswordItem(id);
      return const Right(null); // Éxito
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }
}
