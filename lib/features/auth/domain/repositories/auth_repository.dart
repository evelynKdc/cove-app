import 'package:boveda_app/core/error/failure.dart';
import 'package:boveda_app/features/auth/domain/entities/challenge.dart';
import 'package:boveda_app/features/auth/domain/entities/user.dart';
import 'package:boveda_app/features/auth/domain/entities/zkp_data.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepository {
  Future<Either<Failure, User>> register({
    required String username,
    required ZkpData zkpData,
  });

  Future<Either<Failure, Challenge>> createChallenge({
    required String username,
    required String t,
  });

  Future<Either<Failure, User>> verify({
    required String username,
    required String s,
  });

  Future<Either<Failure, User>> getMyProfile();
}