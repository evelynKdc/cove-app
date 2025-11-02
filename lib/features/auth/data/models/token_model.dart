import '../../domain/entities/token.dart';

class TokenModel extends Token {
  const TokenModel({required super.accessToken});

  factory TokenModel.fromJson(Map<String, dynamic> json) {
    return TokenModel(
      accessToken: json['accessToken'],
    );
  }
}