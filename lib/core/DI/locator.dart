import 'package:boveda_app/core/network/auth_interceptor.dart';
import 'package:boveda_app/core/security/encryption_service.dart';
import 'package:boveda_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:boveda_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:boveda_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:boveda_app/features/auth/domain/usecases/create_challenge.dart';
import 'package:boveda_app/features/auth/domain/usecases/get_my_profile.dart';
import 'package:boveda_app/features/auth/domain/usecases/register.dart';
import 'package:boveda_app/features/auth/domain/usecases/verify.dart';
import 'package:boveda_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:boveda_app/features/auth/services/client_zkp_service.dart';
import 'package:boveda_app/features/passwords/data/datasources/passwords_remote_data_source.dart';
import 'package:boveda_app/features/passwords/data/repositories/passwords_repository_impl.dart';
import 'package:boveda_app/features/passwords/domain/repositories/passwords_repository.dart';
import 'package:boveda_app/features/passwords/domain/usecases/add_password_item.dart';
import 'package:boveda_app/features/passwords/domain/usecases/decrypt_password.dart';
import 'package:boveda_app/features/passwords/domain/usecases/delete_password_item.dart';
import 'package:boveda_app/features/passwords/domain/usecases/get_vault_items.dart';
import 'package:boveda_app/features/passwords/domain/usecases/update_password_item.dart';
import 'package:boveda_app/features/passwords/presentation/cubit/vault_cubit.dart';
import 'package:boveda_app/features/tools/presentation/cubit/generator_cubit.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import '../app/theme/theme_cubit.dart';
import '../network/api_client.dart';
import 'package:flutter/foundation.dart';

final locator = GetIt.instance;

void setupLocator() {
  const String prodUrl = "https://jpb6h1v2-3000.brs.devtunnels.ms/";
  const String devUrl = "https://jpb6h1v2-3000.brs.devtunnels.ms/";

  final String baseUrl = kReleaseMode ? prodUrl : devUrl;
  // --- Core ---
  locator.registerLazySingleton(() => ClientZkpService());
  locator.registerLazySingleton(() => const FlutterSecureStorage());
  locator.registerLazySingleton(
    () => AuthInterceptor(secureStorage: locator()),
  );
  locator.registerLazySingleton(() => EncryptionService());
  // BLoCs/Cubits de App
  locator.registerFactory(() => ThemeCubit());

  // Network
  locator.registerLazySingleton(() => Dio());
  locator.registerLazySingleton(
    () =>
        ApiClient(dio: locator(), baseUrl: baseUrl, authInterceptor: locator()),
  );

  // --- Features - Auth ---
  locator.registerLazySingleton(
    () => AuthCubit(
      registerUseCase: locator(),
      createChallengeUseCase: locator(),
      verifyUseCase: locator(),
      clientZkpService: locator(),
      secureStorage: locator(),
      getMyProfileUseCase: locator(),
    ),
  );
  // Use Cases
  locator.registerFactory(() => Register(repository: locator()));
  locator.registerFactory(() => CreateChallenge(repository: locator()));
  locator.registerFactory(() => Verify(repository: locator()));
  locator.registerFactory(() => GetMyProfile(repository: locator()));
  // Data Sources
  locator.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(apiClient: locator()),
  );

  // Repositories
  locator.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: locator(), secureStorage: locator()),
  );

  // --- Features - Passwords ---
  // Presentation (Cubits)
  locator.registerFactory(() => VaultCubit(
        getVaultItemsUseCase: locator(),
        addPasswordItemUseCase: locator(),
        updatePasswordItemUseCase: locator(),
        deletePasswordItemUseCase: locator(),
      ));

  // Use Cases
  locator.registerFactory(() => GetVaultItems(repository: locator()));
  locator.registerFactory(() => AddPasswordItem(repository: locator()));
  locator.registerFactory(() => DecryptPassword(repository: locator()));
  locator.registerFactory(() => UpdatePasswordItem(repository: locator())); // <-- ¡Añade!
  locator.registerFactory(() => DeletePasswordItem(repository: locator()));
  // Data Sources
  locator.registerLazySingleton<PasswordsRemoteDataSource>(
    () => PasswordsRemoteDataSourceImpl(apiClient: locator()),
  );

  // Repositories
  locator.registerLazySingleton<PasswordsRepository>(
    () => PasswordsRepositoryImpl(
      remoteDataSource: locator(),
      encryptionService: locator(),
      secureStorage: locator(),
    ),
  );

  // --- Features - Tools ---
  
  locator.registerFactory(() => GeneratorCubit());
}
