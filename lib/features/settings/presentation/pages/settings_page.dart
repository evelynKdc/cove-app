import 'package:boveda_app/core/app/theme/theme_cubit.dart';
import 'package:boveda_app/core/app/theme/theme_state.dart';
import 'package:boveda_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authCubit = context.read<AuthCubit>();
    final themeCubit = context.read<ThemeCubit>();

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent, 
        title: Text(
          'Configuración',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      backgroundColor: theme.colorScheme.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---  Cabecera del Perfil ---
            _buildProfileHeader(context, theme),
            const SizedBox(height: 24),

            // --- Sección de Apariencia ---
            _SectionHeader(title: 'APARIENCIA'),
            const SizedBox(height: 12),
            _SettingsTile( 
              context: context,
              icon: Icons.nightlight_round,
              title: 'Modo Oscuro',
              onTap: () {
                themeCubit.toggleTheme();
              },
              trailing: BlocBuilder<ThemeCubit, ThemeState>(
                builder: (context, state) {
                  return Switch(
                    value: state.themeMode == ThemeMode.dark,
                    onChanged: (value) {
                      themeCubit.toggleTheme();
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 24),

            // --- Sección de Cuenta (Cerrar Sesión) ---
            _SectionHeader(title: 'CUENTA'),
            const SizedBox(height: 12),
            _SettingsTile(
              context: context,
              icon: Icons.exit_to_app,
              title: 'Cerrar Sesión',
              onTap: () {
                authCubit.logout();
              },
              isDanger: true,
            ),
          ],
        ),
      ),
    );
  }

  /// Helper para la cabecera del perfil
 Widget _buildProfileHeader(BuildContext context, ThemeData theme) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        String username = 'Cargando...';
        String email = '...';

        if (state is AuthLoginSuccess) {
          username = state.user.username;
          email = '${state.user.username}@cove.app'; 
        }

        return Center(
          child: Column(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: theme.colorScheme.primaryContainer,
                child: Icon(
                  Icons.person_outline,
                  size: 40,
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                username, 
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                email, 
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.primary, 
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _SectionHeader({required String title}) {
    return Text(
      title,
      style: TextStyle(
        color: Colors.grey.shade600,
        fontWeight: FontWeight.w600,
        fontSize: 12,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _SettingsTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Widget? trailing,
    bool isDanger = false,
  }) {
    final theme = Theme.of(context);
    
    // Determina los colores
    final Color iconColor = isDanger ? theme.colorScheme.error : theme.colorScheme.primary;
    final Color iconBackgroundColor = isDanger ? theme.colorScheme.errorContainer : theme.colorScheme.primaryContainer;
    final Color titleColor = isDanger ? theme.colorScheme.error : theme.colorScheme.onSurface;
    
    // Si no se provee un trailing, usa el chevron
    final Widget trailingWidget = trailing ?? Icon(
      Icons.chevron_right,
      color: theme.colorScheme.onSurfaceVariant.withOpacity(0.7),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Card(
        color: theme.cardTheme.color ?? theme.colorScheme.surface,
        elevation: theme.cardTheme.elevation ?? 0,
        shape: theme.cardTheme.shape,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: iconBackgroundColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: iconColor),
                ),
                const SizedBox(width: 16),
                
                // Título
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: titleColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                
                // Widget Trailing (Switch o Chevron)
                trailingWidget,
              ],
            ),
          ),
        ),
      ),
    );
  }
}