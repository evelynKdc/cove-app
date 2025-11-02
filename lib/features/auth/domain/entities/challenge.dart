import 'package:equatable/equatable.dart';

class Challenge extends Equatable {
  final String c; // El desafío del servidor
  const Challenge({required this.c});

  @override
  List<Object> get props => [c];
}