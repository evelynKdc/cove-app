import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/app/theme/theme_cubit.dart';
import 'core/app/theme/theme_state.dart';
import 'core/config/theme/app_theme.dart';
import 'core/config/router/app_router.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, themeState) {
        return MaterialApp.router( 
          title: 'Cove',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeState.themeMode,
          
          routerConfig: AppRouter.router,
          
          builder: (context, child) {
            final authState = context.watch<AuthCubit>().state;
            
            if (authState is AuthInitial) {
              return const Scaffold(
                body: Center(
                  child: CircularProgressIndicator(),
                ),
              );
            }
            
            return child!;
          },
        );
      },
    );
  }
}