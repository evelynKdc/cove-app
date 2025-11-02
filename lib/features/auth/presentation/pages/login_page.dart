
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/auth_cubit.dart';
import '../widgets/login_form.dart'; 

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Theme.of(context).colorScheme.error,
                ),
              );
            } else if (state is AuthLoginSuccess) {

             
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('¡Inicio de sesión exitoso!'),
                  backgroundColor: Colors.green,
                ),
              );
            }
          },
          child: const LoginForm(),
        ),
      
    );
  }
}