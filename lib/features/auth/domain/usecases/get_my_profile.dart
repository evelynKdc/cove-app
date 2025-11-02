import 'package:boveda_app/core/error/failure.dart';
import 'package:boveda_app/core/usecases/usecase.dart';
import 'package:boveda_app/features/auth/domain/entities/user.dart';
import 'package:boveda_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class GetMyProfile implements UseCase<User, NoParams> {
  final AuthRepository repository;
  GetMyProfile({required this.repository});

  @override
  Future<Either<Failure, User>> call(NoParams params) async {
    return await repository.getMyProfile();
  }
}