import 'package:boveda_app/core/widgets/cove_button.dart';
import 'package:boveda_app/core/widgets/cove_text_field.dart';
import 'package:boveda_app/features/passwords/domain/entities/password_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/vault_cubit.dart';

class AddPasswordForm extends StatefulWidget {
  final PasswordItem? itemToEdit;
  final String? decryptedPassword;

  const AddPasswordForm({
    super.key,
    this.itemToEdit,
    this.decryptedPassword,
  });

  @override
  State<AddPasswordForm> createState() => _AddPasswordFormState();
}

class _AddPasswordFormState extends State<AddPasswordForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _usernameController;
  late TextEditingController _urlController;
  late TextEditingController _passwordController;

  bool _isPasswordVisible = true;
  bool get _isEditing => widget.itemToEdit != null;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.itemToEdit?.name ?? '');
    _usernameController = TextEditingController(text: widget.itemToEdit?.username ?? '');
    _urlController = TextEditingController(text: widget.itemToEdit?.url ?? '');
    _passwordController = TextEditingController(text: widget.decryptedPassword ?? '');
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    
    final vaultCubit = context.read<VaultCubit>();
    
    if (_isEditing) {
      vaultCubit.updateItem(
        id: widget.itemToEdit!.id,
        name: _nameController.text,
        username: _usernameController.text,
        url: _urlController.text,
        plainTextPassword: _passwordController.text,
      );
    } else {
      vaultCubit.addNewItem(
        name: _nameController.text,
        username: _usernameController.text,
        url: _urlController.text,
        plainTextPassword: _passwordController.text,
      );
    }
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _urlController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // --- FUNCIONES DE VALIDACIÓN ---

  String? _validateUrl(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    final uri = Uri.tryParse(value);
    if (uri == null || !uri.hasScheme || !uri.hasAuthority) {
      return 'Debe ser una URL válida (ej. https://...)';
    }
    return null;
  }

  String? _validateNotEmpty(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return 'El campo "$fieldName" no puede estar vacío';
    }
    return null;
  }
  
  String? _validateLength(String? value, int minLength) {
     if (value == null || value.length < minLength) {
       return 'Debe tener al menos $minLength caracteres';
     }
     return null;
   }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 24,
        right: 24,
        top: 12, 
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(context, theme),
              const SizedBox(height: 16),

              // 5. CAMBIO: Usamos nuestro nuevo helper
              _buildLabeledTextField(
                context: context,
                label: 'Nombre del servicio',
                controller: _nameController,
                hintText: 'Ej: Google',
                validator: (value) => _validateNotEmpty(value, 'Nombre'),
              ),
              const SizedBox(height: 8),
              
              _buildLabeledTextField(
                context: context,
                label: 'Usuario / Email',
                controller: _usernameController,
                hintText: 'Ej: usuario@email.com',
                validator: (value) => _validateNotEmpty(value, 'Usuario/Email'),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 8),
              
              _buildPasswordTextField(context, theme),
              const SizedBox(height: 8),

              _buildLabeledTextField(
                context: context,
                label: 'Sitio Web (Opcional)',
                controller: _urlController,
                hintText: 'Ej: https://www.google.com',
                validator: _validateUrl, 
                keyboardType: TextInputType.url,
              ),
              const SizedBox(height: 20),
              
              CoveButton(
                text: _isEditing ? 'Guardar Cambios' : 'Guardar',
                onPressed: _submit,
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  /// Helper: Cabecera del Modal (Drag Handle, Título, Cerrar)
  Widget _buildHeader(BuildContext context, ThemeData theme) {
    return Column(
      children: [
        // El "asa" (drag handle)
        Container(
          width: 40,
          height: 4,
          decoration: BoxDecoration(
            color: theme.dividerColor,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 16),
       
        Text(
              _isEditing ? 'Editar Contraseña' : 'Añadir Contraseña',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold
              ),
            ),
 
      ],
    );
  }

  /// Helper: Reutilizable para los campos (Etiqueta + CoveTextField)
  Widget _buildLabeledTextField({
    required BuildContext context,
    required String label,
    required TextEditingController controller,
    required String hintText,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 8),
        CoveTextField(
          controller: controller,
          hintText: hintText,
          validator: validator,
          keyboardType: keyboardType,
        ),
      ],
    );
  }
  
  /// Helper: Campo de Contraseña (con los 2 iconos)
  Widget _buildPasswordTextField(BuildContext context, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Contraseña',
          style: theme.textTheme.labelLarge,
        ),
        const SizedBox(height: 8),
        CoveTextField(
          controller: _passwordController,
          hintText: 'Introduce tu contraseña segura',
          validator: (value) => _validateLength(value, 8),
          obscureText: _isPasswordVisible,
          // 9. CAMBIO: SuffixIcon ahora es un Row
          suffixIcon: Row(
            mainAxisSize: MainAxisSize.min, // Para que no ocupe todo el ancho
            children: [
         
              // Icono de Visibilidad
              IconButton(
                icon: Icon(
                  _isPasswordVisible ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                onPressed: () {
                  setState(() {
                    _isPasswordVisible = !_isPasswordVisible;
                  });
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}