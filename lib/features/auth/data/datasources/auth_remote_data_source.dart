import 'package:boveda_app/core/error/exceptions.dart';
import 'package:boveda_app/core/network/api_client.dart';
import 'package:boveda_app/features/auth/data/models/challenge_model.dart';
import 'package:boveda_app/features/auth/data/models/login_response_model.dart';
import 'package:boveda_app/features/auth/data/models/user_model.dart';
import 'package:boveda_app/features/auth/data/models/zkp_data_model.dart';
import 'package:dio/dio.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> register(String username, ZkpDataModel zkpData);
  Future<ChallengeModel> createChallenge(String username, String t);
  Future<LoginResponseModel> verify(String username, String s);
  Future<UserModel> getMyProfile();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient apiClient;

  AuthRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<UserModel> register(String username, ZkpDataModel zkpData) async {
    try {
      final response = await apiClient.post(
        '/auth/register',
        data: {
          'username': username,
          'zkp': zkpData.toJson(),
        },
      );
      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerException(message: e.response?.data['message'] ?? 'Error de servidor');
    }
  }

  @override
  Future<ChallengeModel> createChallenge(String username, String t) async {
    try {
      final response = await apiClient.post(
        '/auth/login/challenge',
        data: {
          'username': username,
          't': t,
        },
      );
      return ChallengeModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerException(message: e.response?.data['message'] ?? 'Error de servidor');
    }
  }

  @override
  Future<LoginResponseModel> verify(String username, String s) async {
    try {
      final response = await apiClient.post(
        '/auth/login/verify',
        data: {
          'username': username,
          's': s,
        },
      );
      return LoginResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerException(message: e.response?.data['message'] ?? 'Error de servidor');
    }
  }

  @override
  Future<UserModel> getMyProfile() async {
    try {
      final response = await apiClient.get('/auth/profile');
      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerException(message: e.response?.data['message'] ?? 'Error de servidor');
    }
  }
}