import 'package:boveda_app/features/passwords/presentation/cubit/vault_cubit.dart';
import 'package:boveda_app/features/passwords/presentation/widgets/add_password_form.dart';
import 'package:boveda_app/features/passwords/presentation/widgets/password_item_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/DI/locator.dart';

class VaultPage extends StatelessWidget {
  const VaultPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocProvider(
      create: (context) => locator<VaultCubit>()..loadVault(),
      child: Scaffold(
        backgroundColor: theme.colorScheme.background,

        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          leading:  Padding(
              padding: const EdgeInsets.all(14.0), 
              child: SvgPicture.asset(
                'assets/logo.svg',
              ),
            ),
          title: Text(
            'Mi Bóveda',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),

        body: BlocConsumer<VaultCubit, VaultState>(
          listener: (context, state) {
            if (state is VaultError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: theme.colorScheme.error,
                ),
              );
            }
          },
          builder: (context, state) {
            return ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4.0,
                    vertical: 16.0,
                  ),
                  child: Text(
                    'Contraseñas',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                _buildVaultList(context, state),
              ],
            );
          },
        ),

        floatingActionButton: BlocBuilder<VaultCubit, VaultState>(
          builder: (context, state) {
            return FloatingActionButton(
              onPressed: () {
                _showAddPasswordModal(context);
              },
              child: const Icon(Icons.add, size: 28),
            );
          },
        ),
      ),
    );
  }

  Widget _buildVaultList(BuildContext context, VaultState state) {
    if (state is VaultLoading) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32.0),
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (state is VaultSuccess) {
      if (state.items.isEmpty) {
        return _buildEmptyState(context);
      }

      return Column(
        children: [
          // 1. Mapea la lista normal de ítems
          ...state.items.map((item) => PasswordItemTile(item: item)),

          // 2. --- ¡TU IDEA DEL ESQUELETO! ---
          // Si 'isAdding' es true, añade un esqueleto al final
          if (state.isAdding) _buildSkeletonTile(context),
        ],
      );
    }

    if (state is VaultError) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Text('Error: ${state.message}'),
        ),
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildSkeletonTile(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Opacity(
        opacity: 0.5,
        child: Card(
          color: theme.colorScheme.surfaceContainer,
          elevation: 0,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: theme.dividerColor.withOpacity(0.5),
              width: 0.5,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: theme.colorScheme.primaryContainer,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 16,
                        width: 100,
                        color: theme.dividerColor,
                      ),
                      const SizedBox(height: 6),
                      Container(
                        height: 14,
                        width: 150,
                        color: theme.dividerColor,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2.5),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 48.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 80,
              color: theme.colorScheme.onSurface.withOpacity(0.3),
            ),
            const SizedBox(height: 16),
            Text(
              'Tu bóveda está vacía',
              style: theme.textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Presiona el botón "+" para añadir tu primera contraseña.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddPasswordModal(BuildContext vaultContext) {
    showModalBottomSheet(
      context: vaultContext,
      isScrollControlled: true,

      backgroundColor: Theme.of(
        vaultContext,
      ).colorScheme.surfaceContainerHighest,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),

      builder: (_) {
        return BlocProvider.value(
          value: BlocProvider.of<VaultCubit>(vaultContext),
          child: const AddPasswordForm(),
        );
      },
    );
  }
}
