import '../../domain/entities/challenge.dart';

class ChallengeModel extends Challenge {
  const ChallengeModel({required super.c});

  factory ChallengeModel.fromJson(Map<String, dynamic> json) {
    return ChallengeModel(
      c: json['c'],
    );
  }
}