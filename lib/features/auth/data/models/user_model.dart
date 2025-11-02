import '../../domain/entities/user.dart';
import 'zkp_data_model.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.username,
    required super.zkp,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'], 
      username: json['username'],
      zkp: ZkpDataModel.fromJson(json['zkp']),
    );
  }
}