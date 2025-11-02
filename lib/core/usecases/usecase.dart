import 'package:dartz/dartz.dart';

import 'package:equatable/equatable.dart';
import '../error/failure.dart';

abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

/// 'Params' genérico para casos de uso que no necesitan parámetros
class NoParams extends Equatable {
  @override
  List<Object> get props => [];
}