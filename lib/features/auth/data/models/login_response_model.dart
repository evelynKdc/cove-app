import 'package:boveda_app/features/auth/data/models/token_model.dart';
import 'package:boveda_app/features/auth/data/models/user_model.dart';

class LoginResponseModel {
  final TokenModel token;
  final UserModel user;

  const LoginResponseModel({required this.token, required this.user});

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      token: TokenModel.fromJson(json), 
      user: UserModel.fromJson(json['user']),
    );
  }
}