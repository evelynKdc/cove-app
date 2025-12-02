import 'package:boveda_app/core/error/failure.dart';
import 'package:boveda_app/core/usecases/usecase.dart';
import 'package:boveda_app/features/passwords/domain/entities/password_item.dart';
import 'package:boveda_app/features/passwords/domain/repositories/passwords_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

class UpdatePasswordItem implements UseCase<PasswordItem, UpdatePasswordItemParams> {
  final PasswordsRepository repository;
  UpdatePasswordItem({required this.repository});

  @override
  Future<Either<Failure, PasswordItem>> call(UpdatePasswordItemParams params) async {
    return await repository.updatePasswordItem(
      id: params.id,
      name: params.name,
      username: params.username,
      url: params.url,
      plainTextPassword: params.plainTextPassword,
    );
  }
}

class UpdatePasswordItemParams extends Equatable {
  final String id;
  final String name;
  final String username;
  final String url;
  final String plainTextPassword; 

  const UpdatePasswordItemParams({
    required this.id,
    required this.name,
    required this.username,
    required this.url,
    required this.plainTextPassword,
  });

  @override
  List<Object?> get props => [id, name, username, url, plainTextPassword];
}