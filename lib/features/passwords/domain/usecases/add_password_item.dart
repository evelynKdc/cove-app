import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:boveda_app/core/error/failure.dart';
import 'package:boveda_app/core/usecases/usecase.dart';
import '../entities/password_item.dart';
import '../repositories/passwords_repository.dart';

class AddPasswordItem implements UseCase<PasswordItem, AddPasswordItemParams> {
  final PasswordsRepository repository;

  AddPasswordItem({required this.repository});

  @override
  Future<Either<Failure, PasswordItem>> call(AddPasswordItemParams params) async {
    return await repository.addPasswordItem(
      name: params.name,
      username: params.username,
      url: params.url,
      plainTextPassword: params.plainTextPassword,
    );
  }
}

class AddPasswordItemParams extends Equatable {
  final String name;
  final String username;
  final String url;
  final String plainTextPassword;

  const AddPasswordItemParams({
    required this.name,
    required this.username,
    required this.url,
    required this.plainTextPassword,
  });

  @override
  List<Object> get props => [name, username, url, plainTextPassword];
}