import 'package:equatable/equatable.dart';

class ZkpData extends Equatable {
  final String publicKeyY;
  final String p;
  final String g;

  const ZkpData({
    required this.publicKeyY,
    required this.p,
    required this.g,
  });

  @override
  List<Object> get props => [publicKeyY, p, g];
}