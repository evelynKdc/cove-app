import 'package:boveda_app/core/error/failure.dart';
import 'package:boveda_app/core/usecases/usecase.dart';
import 'package:boveda_app/features/auth/domain/entities/user.dart';
import 'package:boveda_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

class Verify implements UseCase<User, VerifyParams> {
  final AuthRepository repository;
  Verify({required this.repository});

  @override
  Future<Either<Failure, User>> call(VerifyParams params) async {
    return await repository.verify(
      username: params.username,
      s: params.s,
    );
  }
}

class VerifyParams extends Equatable {
  final String username;
  final String s;
  const VerifyParams({required this.username, required this.s});
  @override
  List<Object> get props => [username, s];
}