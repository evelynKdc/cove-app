import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/widgets/cove_button.dart';
import '../../../../core/widgets/cove_text_field.dart';
import '../cubit/auth_cubit.dart';
import '../pages/register_page.dart'; 

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordObscured = true;

  void _submitLogin() {
    if (!_formKey.currentState!.validate()) return;

    context.read<AuthCubit>().login(
          username: _usernameController.text,
          masterPassword: _passwordController.text,
        );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: MediaQuery.of(context).padding.top + 80),
              
              SvgPicture.asset(
                'assets/logo.svg',
                height: 100,
              ),
              const SizedBox(height: 16),
              Text(
                'Bienvenido a Cove',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              Text(
                'Accede a tu bóveda segura',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 40),

              // Campo de Usuario
              CoveTextField(
                controller: _usernameController,
                hintText: 'Nombre de usuario',
                icon: Icons.person_outline,
              ),
              const SizedBox(height: 16),

              // Campo de Contraseña
              _buildPasswordField(),
              const SizedBox(height: 32),

              // Botón de Envío
              BlocBuilder<AuthCubit, AuthState>(
                builder: (context, state) {
                  return CoveButton(
                    text: 'Iniciar Sesión',
                    onPressed: _submitLogin,
                    isLoading: state is AuthLoading,
                  );
                },
              ),
              const SizedBox(height: 24),

              // Link a Registro
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('¿No tienes una cuenta?'),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => const RegisterPage(),
                      ));
                    },
                    child: const Text('Crea una'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField() {
    return TextFormField(
      controller: _passwordController,
      obscureText: _isPasswordObscured,
      decoration: InputDecoration(
        hintText: 'Contraseña Maestra',
        prefixIcon: Icon(
          Icons.lock_outline,
          color: Theme.of(context).colorScheme.primary,
        ),
        suffixIcon: IconButton(
          icon: Icon(
            _isPasswordObscured ? Icons.visibility_off : Icons.visibility,
          ),
          onPressed: () {
            setState(() {
              _isPasswordObscured = !_isPasswordObscured;
            });
          },
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'La contraseña no puede estar vacía';
        }
        return null;
      },
    );
  }
}