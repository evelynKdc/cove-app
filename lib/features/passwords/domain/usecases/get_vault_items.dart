import 'package:dartz/dartz.dart';
import 'package:boveda_app/core/error/failure.dart';
import 'package:boveda_app/core/usecases/usecase.dart';
import '../entities/password_item.dart';
import '../repositories/passwords_repository.dart';

class GetVaultItems implements UseCase<List<PasswordItem>, NoParams> {
  final PasswordsRepository repository;

  GetVaultItems({required this.repository});

  @override
  Future<Either<Failure, List<PasswordItem>>> call(NoParams params) async {
    return await repository.getVaultItems();
  }
}