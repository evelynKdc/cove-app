import 'package:dio/dio.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/password_item_model.dart';
import 'package:boveda_app/features/passwords/dto/create_password_item_dto.dart'; 

abstract class PasswordsRemoteDataSource {
  Future<List<PasswordItemModel>> getVaultItems();
  Future<PasswordItemModel> createPasswordItem(CreatePasswordItemDto createDto);
  // TODO: Añadir updatePasswordItem y deletePasswordItem
}

class PasswordsRemoteDataSourceImpl implements PasswordsRemoteDataSource {
  final ApiClient apiClient;

  PasswordsRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<PasswordItemModel>> getVaultItems() async {
    try {
      final response = await apiClient.get('/passwords');
      return (response.data as List)
          .map((itemJson) => PasswordItemModel.fromJson(itemJson))
          .toList();
    } on DioException catch (e) {
      throw ServerException(message: e.response?.data['message'] ?? 'Error de servidor');
    }
  }

  @override
  Future<PasswordItemModel> createPasswordItem(CreatePasswordItemDto createDto) async {
    try {
      final response = await apiClient.post(
        '/passwords',
        data: createDto.toJson(), 
      );
      return PasswordItemModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerException(message: e.response?.data['message'] ?? 'Error de servidor');
    }
  }
}