import '../../domain/entities/password_item.dart';

class PasswordItemModel extends PasswordItem {
  const PasswordItemModel({
    required super.id,
    required super.name,
    required super.username,
    required super.url,
    required super.encryptedData,
  });

  factory PasswordItemModel.fromJson(Map<String, dynamic> json) {
    return PasswordItemModel(
      id: json['_id'], 
      name: json['name'],
      username: json['username'],
      url: json['url'],
      encryptedData: json['encryptedData'],
    );
  }
}