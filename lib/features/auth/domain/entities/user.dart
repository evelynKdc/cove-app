
import 'package:equatable/equatable.dart';

import 'zkp_data.dart'; 

class User extends Equatable {
  final String id;
  final String username;
  final ZkpData zkp;

  const User({
    required this.id,
    required this.username,
    required this.zkp,
  });

  @override
  List<Object> get props => [id, username, zkp];
}