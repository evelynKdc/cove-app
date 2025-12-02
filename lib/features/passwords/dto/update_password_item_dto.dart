
class UpdatePasswordItemDto {
  final String? name;
  final String? username;
  final String? url;
  final String? encryptedData; 

  UpdatePasswordItemDto({
    this.name,
    this.username,
    this.url,
    this.encryptedData,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (name != null) data['name'] = name;
    if (username != null) data['username'] = username;
    if (url != null) data['url'] = url;
    if (encryptedData != null) data['encryptedData'] = encryptedData;
    return data;
  }
}