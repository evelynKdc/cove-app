import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:boveda_app/core/usecases/usecase.dart';
import 'package:boveda_app/features/auth/domain/usecases/create_challenge.dart';
import 'package:boveda_app/features/auth/domain/usecases/get_my_profile.dart';
import 'package:boveda_app/features/auth/domain/usecases/verify.dart';
import 'package:boveda_app/features/auth/services/client_zkp_service.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/register.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final Register registerUseCase;
  final CreateChallenge createChallengeUseCase;
  final Verify verifyUseCase;
  final GetMyProfile getMyProfileUseCase;
  final ClientZkpService clientZkpService;
  final FlutterSecureStorage secureStorage;
  late final StreamSubscription<AuthState> _authStateSubscription;
  final _authStateController = StreamController<AuthState>.broadcast();
  Stream<AuthState> get authStateStream => _authStateController.stream;
  AuthCubit({
    required this.registerUseCase,
    required this.createChallengeUseCase,
    required this.verifyUseCase,
    required this.getMyProfileUseCase,
    required this.clientZkpService,
    required this.secureStorage,
  }) : super(AuthInitial()) {
    _authStateSubscription = stream.listen((state) {
      _authStateController.add(state);
    });
  }
  @override
  Future<void> close() {
    _authStateSubscription.cancel();
    _authStateController.close();
    return super.close();
  }

 Future<void> checkAuthStatus() async {
    try {
      final token = await secureStorage.read(key: 'access_token');

      if (token != null) {
        await _fetchAndSetUser();
      } else {
        emit(AuthUnauthenticated());
      }
    } catch (e) {
      emit(AuthUnauthenticated());
    }
  }

  Future<void> logout() async {
    print('Logging out user...');
    await secureStorage.delete(key: 'access_token');
    await secureStorage.delete(key: 'current_username');
    emit(AuthUnauthenticated());
  }

  Future<void> register({
    required String username,
    required String masterPassword,
  }) async {
    try {
      emit(AuthLoading());

      final zkpData = await clientZkpService.generateZkpKeys(masterPassword);

      await secureStorage.write(
        key: 'master_password_$username',
        value: masterPassword,
      );

      final params = RegisterParams(username: username, zkpData: zkpData);

      final result = await registerUseCase(params);

      result.fold(
        (failure) {
          emit(AuthError(message: _mapFailureToMessage(failure)));
        },
        (user) {
          emit(AuthRegistrationSuccess(user: user));
        },
      );
    } catch (e) {
      emit(AuthError(message: 'Ocurrió un error local: ${e.toString()}'));
    }
  }

  Future<void> login({
    required String username,
    required String masterPassword,
  }) async {
    try {
      emit(AuthLoading());

      final commitment = clientZkpService.createCommitment();
      final t = commitment.t;
      final r = commitment.r;

      final challengeParams = CreateChallengeParams(
        username: username,
        t: t.toString(),
      );
      final challengeResult = await createChallengeUseCase(challengeParams);

      await challengeResult.fold(
        (failure) {
          emit(AuthError(message: _mapFailureToMessage(failure)));
        },
        (challenge) async {
          final c = BigInt.parse(challenge.c);

          final s = await clientZkpService.createResponse(
            r: r,
            c: c,
            masterPassword: masterPassword,
          );

          final verifyParams = VerifyParams(
            username: username,
            s: s.toString(),
          );
          final verifyResult = await verifyUseCase(verifyParams);

          verifyResult.fold(
            (failure) {
              emit(AuthError(message: 'Contraseña incorrecta.'));
            },
            (user) async {
              await secureStorage.write(
                key: 'master_password_$username',
                value: masterPassword,
              );
              await secureStorage.write(
                key: 'current_username',
                value: username,
              );
              emit(AuthLoginSuccess(user: user));
            },
          );
        },
      );
    } on Failure catch (failure) {
      emit(AuthError(message: _mapFailureToMessage(failure)));
    } catch (e) {
      emit(AuthError(message: 'Ocurrió un error inesperado: ${e.toString()}'));
    }
  }

Future<void> _fetchAndSetUser() async {
    final result = await getMyProfileUseCase(NoParams());
    result.fold(
      (failure) {
        emit(AuthUnauthenticated());
      },
      (user) {
        emit(AuthLoginSuccess(user: user));
      },
    );
  }
  // Helper para convertir Failures en mensajes legibles
  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return failure.message;
      case NetworkFailure:
        return 'Sin conexión a internet. Por favor, inténtalo de nuevo.';
      default:
        return 'Error inesperado. Por favor, contacta a soporte.';
    }
  }
}
