import 'package:flutter/material.dart';
import '../../domain/entities/password_item.dart';
import '../cubit/vault_cubit.dart';

class DeleteConfirmationDialog extends StatelessWidget {
  final VaultCubit vaultCubit;
  final PasswordItem item;
  final BuildContext pageContext; 

  const DeleteConfirmationDialog({
    super.key,
    required this.vaultCubit,
    required this.item,
    required this.pageContext,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final bool isDarkMode = theme.brightness == Brightness.dark;
    final Color dialogBackground = isDarkMode 
        ? const Color(0xFF1C1C1E) 
        : theme.colorScheme.surfaceContainerHighest; 

    final Color primaryColor = isDarkMode 
        ? theme.colorScheme.primary 
        : theme.colorScheme.primary;

    return Dialog(
      backgroundColor: dialogBackground,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min, 
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: primaryColor.withOpacity(0.1),
              child: Icon(
                Icons.warning_amber_rounded, 
                color: primaryColor,
                size: 30,
              ),
            ),
            const SizedBox(height: 16),
            
            Text(
              '¿Eliminar Contraseña?',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),

            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                children: [
                  const TextSpan(text: 'Estás a punto de eliminar permanentemente la contraseña de '),
                  TextSpan(
                    text: item.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const TextSpan(text: '. Esta acción no se puede deshacer.'),
                ],
              ),
            ),
            const SizedBox(height: 24),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.error,
                foregroundColor: theme.colorScheme.onError,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                vaultCubit.deleteItem(item.id);
                Navigator.of(context).pop();
                Navigator.of(pageContext).pop();
              },
              child: const Text('Eliminar', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 8),

            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                'Cancelar',
                style: TextStyle(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}