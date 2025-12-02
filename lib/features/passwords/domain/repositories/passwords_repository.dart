import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/password_item.dart';

abstract class PasswordsRepository {
  Future<Either<Failure, List<PasswordItem>>> getVaultItems();

  Future<Either<Failure, PasswordItem>> addPasswordItem({
    required String name,
    required String username,
    required String url,
    required String plainTextPassword, 
  });

  Future<Either<Failure, String>> decryptPassword(PasswordItem item);
  Future<Either<Failure, PasswordItem>> updatePasswordItem({
    required String id,
    String? name,
    String? username,
    String? url,
    String? plainTextPassword, 
  });

  Future<Either<Failure, void>> deletePasswordItem(String id);
}