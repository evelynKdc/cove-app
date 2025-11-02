import 'package:boveda_app/core/DI/locator.dart';
import 'package:boveda_app/features/tools/presentation/cubit/generator_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; 
import 'package:flutter_bloc/flutter_bloc.dart';

class ToolsPage extends StatelessWidget {
  const ToolsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => locator<GeneratorCubit>()..generatePassword(),
      child: const GeneratorView(), 
    );
  }
}

class GeneratorView extends StatelessWidget {
  const GeneratorView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Herramientas'),
        backgroundColor: Colors.transparent,
        elevation: 0, 
      ),
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPasswordDisplay(context),
              
              const SizedBox(height: 24),

              Text(
                'Opciones',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              _buildOptionsContainer(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordDisplay(BuildContext context) {
    return BlocBuilder<GeneratorCubit, GeneratorState>(
      buildWhen: (prev, curr) => prev.generatedPassword != curr.generatedPassword,
      builder: (context, state) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainer,
            borderRadius: BorderRadius.circular(16), 
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'CONTRASEÑA SEGURA',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  letterSpacing: 0.5, 
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      state.generatedPassword,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontFamily: 'monospace',
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  
                  IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.surface,
                    ),
                    icon: Icon(Icons.refresh, color: Theme.of(context).colorScheme.primary),
                    onPressed: () {
                      context.read<GeneratorCubit>().generatePassword();
                    },
                  ),
                  
                  IconButton(
                    icon: const Icon(Icons.copy_outlined),
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: state.generatedPassword));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('¡Copiada al portapapeles!')),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOptionsContainer(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _buildSliderOption(context),
          Divider(
            height: 1, 
            thickness: 0.5, 
            color: Theme.of(context).dividerColor,
          ),
          _buildSwitchOption(
            context,
            title: 'Incluir Mayúsculas (A-Z)',
            selector: (state) => state.includeUppercase,
            onChanged: (value) {
              context.read<GeneratorCubit>().updateUppercase(value);
            },
          ),
          _buildSwitchOption(
            context,
            title: 'Incluir Números (0-9)',
            selector: (state) => state.includeNumbers,
            onChanged: (value) {
              context.read<GeneratorCubit>().updateNumbers(value);
            },
          ),
          _buildSwitchOption(
            context,
            title: 'Incluir Símbolos (#\$%)',
            selector: (state) => state.includeSymbols,
            onChanged: (value) {
              context.read<GeneratorCubit>().updateSymbols(value);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSliderOption(BuildContext context) {
    return BlocBuilder<GeneratorCubit, GeneratorState>(
      buildWhen: (prev, curr) => prev.length != curr.length,
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          child: Row(
            children: [
              Text('Longitud', style: Theme.of(context).textTheme.bodyLarge),
              Expanded(
                child: Slider(
                  value: state.length.toDouble(),
                  min: 8,
                  max: 48,
                  divisions: 40,
                  label: state.length.toString(),
                  activeColor: Theme.of(context).colorScheme.primary,
                  onChanged: (value) {
                    context.read<GeneratorCubit>().updateLength(value);
                  },
                ),
              ),
              Text(
                state.length.toString(),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSwitchOption(
    BuildContext context, {
    required String title,
    required bool Function(GeneratorState) selector,
    required ValueChanged<bool> onChanged,
  }) {
    return BlocBuilder<GeneratorCubit, GeneratorState>(
      buildWhen: (prev, curr) => selector(prev) != selector(curr),
      builder: (context, state) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: Theme.of(context).textTheme.bodyLarge),
            Switch(
              value: selector(state),
              onChanged: onChanged,
            ),
          ],
        );
      },
    );
  }
}