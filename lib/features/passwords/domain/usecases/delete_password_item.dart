import 'package:boveda_app/core/error/failure.dart';
import 'package:boveda_app/core/usecases/usecase.dart';
import 'package:boveda_app/features/passwords/domain/repositories/passwords_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

class DeletePasswordItem implements UseCase<void, DeletePasswordItemParams> {
  final PasswordsRepository repository;
  DeletePasswordItem({required this.repository});

  @override
  Future<Either<Failure, void>> call(DeletePasswordItemParams params) async {
    return await repository.deletePasswordItem(params.id);
  }
}

class DeletePasswordItemParams extends Equatable {
  final String id;
  const DeletePasswordItemParams({required this.id});
  @override
  List<Object> get props => [id];
}