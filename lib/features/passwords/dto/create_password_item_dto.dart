class CreatePasswordItemDto {
  final String name;
  final String username;
  final String url;
  final String encryptedData;

  CreatePasswordItemDto({
    required this.name,
    required this.username,
    required this.url,
    required this.encryptedData,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'username': username,
      'url': url,
      'encryptedData': encryptedData,
    };
  }
}