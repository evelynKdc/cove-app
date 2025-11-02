import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/user.dart';
import '../entities/zkp_data.dart';
import '../repositories/auth_repository.dart';

class Register implements UseCase<User, RegisterParams> {
  final AuthRepository repository;

  Register({required this.repository});

  @override
  Future<Either<Failure, User>> call(RegisterParams params) async {
    return await repository.register(
      username: params.username,
      zkpData: params.zkpData,
    );
  }
}

class RegisterParams extends Equatable {
  final String username;
  final ZkpData zkpData;

  const RegisterParams({required this.username, required this.zkpData});

  @override
  List<Object> get props => [username, zkpData];
}