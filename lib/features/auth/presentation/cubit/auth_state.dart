part of 'auth_cubit.dart'; 

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthRegistrationSuccess extends AuthState {
  final User user; 

  const AuthRegistrationSuccess({required this.user});

  @override
  List<Object> get props => [user];
}

class AuthError extends AuthState {
  final String message; 

  const AuthError({required this.message});

  @override
  List<Object> get props => [message];
}

class AuthLoginSuccess extends AuthState {
  final User user;

  const AuthLoginSuccess({required this.user});

  @override
  List<Object> get props => [user];
}

class AuthUnauthenticated extends AuthState {}