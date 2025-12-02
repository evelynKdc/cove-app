import 'package:boveda_app/core/DI/locator.dart';
import 'package:boveda_app/core/widgets/cove_button.dart';
import 'package:boveda_app/features/passwords/domain/usecases/decrypt_password.dart';
import 'package:boveda_app/features/passwords/presentation/cubit/vault_cubit.dart';
import 'package:boveda_app/features/passwords/presentation/widgets/add_password_form.dart';
import 'package:boveda_app/features/passwords/presentation/widgets/delete_confirmation_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; 
import '../../domain/entities/password_item.dart';

class PasswordDetailView extends StatefulWidget {
  final PasswordItem item;
  const PasswordDetailView({super.key, required this.item});

  @override
  State<PasswordDetailView> createState() => _PasswordDetailViewState();
}

class _PasswordDetailViewState extends State<PasswordDetailView> {
  String? _decryptedPassword;
  bool _isLoading = true;
  String? _error;
  bool _isPasswordVisible = false;

  @override
  void initState() {
    super.initState();
    _performDecryption();
  }

  Future<void> _performDecryption() async {
    final decryptUseCase = locator<DecryptPassword>();
    final params = DecryptPasswordParams(item: widget.item);
    final result = await decryptUseCase(params);
    
    result.fold(
      (failure) {
        if (mounted) {
          setState(() {
            _isLoading = false;
            _error = failure.message;
          });
        }
      },
      (password) {
        if (mounted) {
          setState(() {
            _isLoading = false;
            _decryptedPassword = password;
          });
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildDragHandle(context),
          const SizedBox(height: 16),
          
          _buildHeader(context, theme),
          const SizedBox(height: 24),
          
          _buildDetailRows(context, theme),
          const SizedBox(height: 32),
          
          _buildActionButtons(context),
        ],
      ),
    );
  }

  /// Helper para arrastrar
  Widget _buildDragHandle(BuildContext context) {
    return Center(
      child: Container(
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: Theme.of(context).dividerColor,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  /// Helper: El cabezal (Icono + Título)
  Widget _buildHeader(BuildContext context, ThemeData theme) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainer,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: theme.dividerColor.withOpacity(0.5),
              width: 0.5,
            ),
          ),
          child: Icon(
            Icons.vpn_key_outlined, 
            size: 32,
            color: theme.colorScheme.primary,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          widget.item.name,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }


  Widget _buildDetailRows(BuildContext context, ThemeData theme) {
    return Column(
      children: [
        _buildDetailRow(
          context: context,
          theme: theme,
          icon: Icons.person_outline,
          label: 'Usuario',
          value: widget.item.username,
          actions: [
            _buildCopyButton(context, widget.item.username),
          ],
        ),
        const SizedBox(height: 12),
        
        _buildDetailRow(
          context: context,
          theme: theme,
          icon: Icons.lock_outline,
          label: 'Contraseña',
          child: _buildPasswordValue(theme),
          actions: [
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
            _buildCopyButton(context, _decryptedPassword ?? ''),
          ],
        ),
        const SizedBox(height: 12),
        
        _buildDetailRow(
          context: context,
          theme: theme,
          icon: Icons.link_outlined,
          label: 'Sitio web',
          value: widget.item.url,
          actions: [
            // IconButton(
            //   icon: Icon(
            //     Icons.open_in_new_outlined,
            //     color: theme.colorScheme.onSurfaceVariant,
            //   ),
            //   onPressed: () {
              // TODO: Implementar lógica de abrir URL
            //   },
            // ),
          ],
        ),
      ],
    );
  }

  /// Helper: El widget base para cada fila 
  Widget _buildDetailRow({
    required BuildContext context,
    required ThemeData theme,
    required IconData icon,
    required String label,
    String? value,
    Widget? child, 
    required List<Widget> actions,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: theme.colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 2),
                child ?? Text(
                  value ?? '',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          ...actions,
        ],
      ),
    );
  }

  /// Helper: Muestra la contraseña (Loading, Error, Texto)
  Widget _buildPasswordValue(ThemeData theme) {
    if (_isLoading) {
      return const SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    }
    
    if (_error != null) {
      return Text('Error', style: TextStyle(color: theme.colorScheme.error));
    }
    
    final textToShow = _isPasswordVisible
        ? _decryptedPassword ?? ''
        : '•' * (_decryptedPassword?.length ?? 10);
        
    return Text(
      textToShow,
      style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
    );
  }

  /// Helper: Botón de Copiar 
  Widget _buildCopyButton(BuildContext context, String text) {
    return IconButton(
      icon: Icon(
        Icons.copy_outlined,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
      onPressed: () {
        if (text.isNotEmpty) {
          Clipboard.setData(ClipboardData(text: text));
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('¡Copiado al portapapeles!')),
          );
        }
      },
    );
  }

Widget _buildActionButtons(BuildContext context) {
    final vaultCubit = context.read<VaultCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CoveButton(
          text: 'Editar',
          onPressed: () {
            Navigator.of(context).pop();
            
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
      
              builder: (_) {
                return BlocProvider.value(
                  value: vaultCubit,
                  child: AddPasswordForm(
                    itemToEdit: widget.item,
                    decryptedPassword: _decryptedPassword,
                  ),
                );
              },
    );
          },
        ),
        const SizedBox(height: 8),
        
        TextButton(
          child: Text(
            'Eliminar',
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
          onPressed: () {
            _showDeleteConfirmation(context, vaultCubit);
          },
        ),
      ],
    );
  }

  /// Helper: Muestra un diálogo de confirmación de borrado
 void _showDeleteConfirmation(BuildContext pageContext, VaultCubit vaultCubit) {
    showDialog(
      context: pageContext,
      barrierColor: Colors.black.withOpacity(0.5), 
      builder: (dialogContext) {
        return DeleteConfirmationDialog(
          vaultCubit: vaultCubit,
          item: widget.item,
          pageContext: pageContext, 
        );
      },
    );
  }
}

