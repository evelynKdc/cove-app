import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../cubit/auth_cubit.dart';
import '../widgets/register_form.dart';
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthCubit, AuthState>(
          listener: (context, state)  async{
            if (state is AuthError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Theme.of(context).colorScheme.error,
                ),
              );
            } else if (state is AuthRegistrationSuccess) {
             ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('¡Registro exitoso! Por favor, inicia sesión.'),
                  backgroundColor: Colors.green,
                  duration: const Duration(seconds: 2), // Démosle 2 segundos
                ),
              );
              context.go('/login');
            }
          },
          
          child: const RegisterForm(),
        ),
      
    );
  }
}