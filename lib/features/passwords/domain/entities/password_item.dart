import 'package:equatable/equatable.dart';

class PasswordItem extends Equatable {
  final String id; 
  final String name;
  final String username;
  final String url;
  final String encryptedData; 

  const PasswordItem({
    required this.id,
    required this.name,
    required this.username,
    required this.url,
    required this.encryptedData,
  });

  @override
  List<Object> get props => [id, name, username, url, encryptedData];
}