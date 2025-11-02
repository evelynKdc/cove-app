import 'package:boveda_app/core/error/exceptions.dart';
import 'package:boveda_app/core/error/failure.dart';
import 'package:boveda_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:boveda_app/features/auth/data/models/zkp_data_model.dart';
import 'package:boveda_app/features/auth/domain/entities/challenge.dart';
import 'package:boveda_app/features/auth/domain/entities/user.dart';
import 'package:boveda_app/features/auth/domain/entities/zkp_data.dart';
import 'package:boveda_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final FlutterSecureStorage secureStorage;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.secureStorage,
  });

  @override
  Future<Either<Failure, User>> register({
    required String username,
    required ZkpData zkpData,
  }) async {
    try {
      final zkpDataModel = ZkpDataModel(
        publicKeyY: zkpData.publicKeyY,
        p: zkpData.p,
        g: zkpData.g,
      );
      final userModel = await remoteDataSource.register(username, zkpDataModel);
      return Right(userModel);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, Challenge>> createChallenge({
    required String username,
    required String t,
  }) async {
    try {
      final challengeModel = await remoteDataSource.createChallenge(username, t);
      return Right(challengeModel);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on DioException {
      return Left(NetworkFailure(message: 'No hay conexión a internet'));
    }
  }

  @override
  Future<Either<Failure, User>> verify({
    required String username,
    required String s,
  }) async {
    try {
      final loginResponse = await remoteDataSource.verify(username, s);
      
      await secureStorage.write(
        key: 'access_token',
        value: loginResponse.token.accessToken,
      );
      
      return Right(loginResponse.user);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on DioException {
      return Left(NetworkFailure(message: 'No hay conexión a internet'));
    }
  }
  
  @override
  Future<Either<Failure, User>> getMyProfile() async {
    try {
      final userModel = await remoteDataSource.getMyProfile();
      return Right(userModel);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on DioException {
      return Left(NetworkFailure(message: 'Sesión inválida o expirada'));
    }
  }
}