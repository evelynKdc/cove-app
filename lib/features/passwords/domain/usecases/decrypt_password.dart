import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:boveda_app/core/error/failure.dart';
import 'package:boveda_app/core/usecases/usecase.dart';
import '../entities/password_item.dart';
import '../repositories/passwords_repository.dart';

class DecryptPassword implements UseCase<String, DecryptPasswordParams> {
  final PasswordsRepository repository;

  DecryptPassword({required this.repository});

  @override
  Future<Either<Failure, String>> call(DecryptPasswordParams params) async {
    return await repository.decryptPassword(params.item);
  }
}

class DecryptPasswordParams extends Equatable {
  final PasswordItem item;
  const DecryptPasswordParams({required this.item});
  @override
  List<Object> get props => [item];
}