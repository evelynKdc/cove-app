import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/challenge.dart';
import '../repositories/auth_repository.dart';

class CreateChallenge implements UseCase<Challenge, CreateChallengeParams> {
  final AuthRepository repository;
  CreateChallenge({required this.repository});

  @override
  Future<Either<Failure, Challenge>> call(CreateChallengeParams params) async {
    return await repository.createChallenge(
      username: params.username,
      t: params.t,
    );
  }
}

class CreateChallengeParams extends Equatable {
  final String username;
  final String t;
  const CreateChallengeParams({required this.username, required this.t});
  @override
  List<Object> get props => [username, t];
}