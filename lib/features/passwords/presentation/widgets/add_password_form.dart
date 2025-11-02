import 'package:boveda_app/core/widgets/cove_button.dart';
import 'package:boveda_app/core/widgets/cove_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/vault_cubit.dart';

class AddPasswordForm extends StatefulWidget {
  const AddPasswordForm({super.key});

  @override
  State<AddPasswordForm> createState() => _AddPasswordFormState();
}

class _AddPasswordFormState extends State<AddPasswordForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _urlController = TextEditingController();
  final _passwordController = TextEditingController();

  void _submit() {
    if (_formKey.currentState!.validate()) {
      context.read<VaultCubit>().addNewItem(
            name: _nameController.text,
            username: _usernameController.text,
            url: _urlController.text,
            plainTextPassword: _passwordController.text,
          );
      Navigator.of(context).pop();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _urlController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 24,
        right: 24,
        top: 24,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Añadir Nuevo Ítem',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 24),
              CoveTextField(controller: _nameController, hintText: 'Nombre (ej. Gmail)'),
              const SizedBox(height: 16),
              CoveTextField(controller: _usernameController, hintText: 'Usuario/Email'),
              const SizedBox(height: 16),
              CoveTextField(controller: _urlController, hintText: 'URL (ej. https://gmail.com)'),
              const SizedBox(height: 16),
              CoveTextField(controller: _passwordController, hintText: 'Contraseña'),
              const SizedBox(height: 32),
              CoveButton(
                text: 'Guardar Ítem',
                onPressed: _submit,
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}