import '../../domain/entities/zkp_data.dart';

class ZkpDataModel extends ZkpData {
  const ZkpDataModel({
    required super.publicKeyY,
    required super.p,
    required super.g,
  });

  factory ZkpDataModel.fromJson(Map<String, dynamic> json) {
    return ZkpDataModel(
      publicKeyY: json['publicKeyY'],
      p: json['p'],
      g: json['g'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'publicKeyY': publicKeyY,
      'p': p,
      'g': g,
    };
  }
}