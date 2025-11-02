import 'package:boveda_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'app.dart';
import 'core/DI/locator.dart' as di;
import 'core/app/theme/theme_cubit.dart';
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inyección de Dependencias
  di.setupLocator();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => di.locator<ThemeCubit>(),
        ),
        BlocProvider(
          create: (_) => di.locator<AuthCubit>()
            ..checkAuthStatus(), 
        ),
      ],
      child: const App(),
    );
  }
}