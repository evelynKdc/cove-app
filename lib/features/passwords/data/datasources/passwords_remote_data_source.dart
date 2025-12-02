import 'package:boveda_app/features/passwords/dto/update_password_item_dto.dart';
import 'package:dio/dio.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/password_item_model.dart';
import 'package:boveda_app/features/passwords/dto/create_password_item_dto.dart'; 

abstract class PasswordsRemoteDataSource {
  Future<List<PasswordItemModel>> getVaultItems();
  Future<PasswordItemModel> createPasswordItem(CreatePasswordItemDto createDto);
  Future<PasswordItemModel> updatePasswordItem(String id, UpdatePasswordItemDto updateDto);
  Future<void> deletePasswordItem(String id);
}

class PasswordsRemoteDataSourceImpl implements PasswordsRemoteDataSource {
  final ApiClient apiClient;

  PasswordsRemoteDataSourceImpl({required this.apiClient});

ServerException _handleDioException(DioException e) {
    // 1. Revisa si es un error 400 (Bad Request)
    if (e.response?.statusCode == 400 && e.response?.data['message'] != null) {
      
      // 2. 'message' puede ser un String o una List
      final messageData = e.response!.data['message'];
      
      if (messageData is List && messageData.isNotEmpty) {
        // 3. Es una lista (como ["url must be a URL address"]),
        // así que toma el primer mensaje.
        return ServerException(message: messageData.first);
      } else if (messageData is String) {
        // 4. Es solo un string
        return ServerException(message: messageData);
      }
    }
    
    // 5. Si es otro error (500, 404, etc.), usa el mensaje genérico
    return ServerException(message: e.response?.data['message'] ?? 'Error de servidor');
  }
  @override
  Future<List<PasswordItemModel>> getVaultItems() async {
    try {
      final response = await apiClient.get('/passwords');
      return (response.data as List)
          .map((itemJson) => PasswordItemModel.fromJson(itemJson))
          .toList();
    } on DioException catch (e) {
      throw _handleDioException(e);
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
      throw _handleDioException(e);
    }
  }

  @override
  Future<PasswordItemModel> updatePasswordItem(String id, UpdatePasswordItemDto updateDto) async {
    try {
      final response = await apiClient.put(
        '/passwords/$id', 
        data: updateDto.toJson(),
      );
      return PasswordItemModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  @override
  Future<void> deletePasswordItem(String id) async {
    try {
      await apiClient.delete('/passwords/$id'); 
      return; 
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }
}