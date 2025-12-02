import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppLoadingScreen extends StatefulWidget {
  const AppLoadingScreen({super.key});

  @override
  State<AppLoadingScreen> createState() => _AppLoadingScreenState();
}

class _AppLoadingScreenState extends State<AppLoadingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  Timer? _phraseTimer;
  int _phraseIndex = 0;
  final List<String> _phrases = [
    'Tu fortaleza digital personal.',
    'Cifrando tu tranquilidad...',
    'Un solo lugar para todo lo importante.',
  ];

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _phraseTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (mounted) {
        setState(() {
          _phraseIndex = (_phraseIndex + 1) % _phrases.length;
        });
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _phraseTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),

              ScaleTransition(
                scale: _animation,
                child: SizedBox(
                  width: 100,
                  height: 100,
                  child: SvgPicture.asset('assets/logo.svg'),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Cove',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineLarge?.copyWith(
                  color: theme.colorScheme.onBackground,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              Align(
                child: SizedBox(
                  width: 120,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      color: theme.colorScheme.primary,
                      backgroundColor: theme.colorScheme.surfaceContainer,
                    ),
                  ),
                ),
              ),

              const Spacer(),

              AnimatedSwitcher(
                duration: const Duration(milliseconds: 900),
                transitionBuilder: (Widget child, Animation<double> animation) {
                  final isNewChild = child.key == ValueKey<int>(_phraseIndex);
                  
                  final inAnimation = Tween<Offset>(
                    begin: const Offset(0.0, 1.0), 
                    end: Offset.zero,
                  ).animate(animation);
                  final outAnimation = Tween<Offset>(
                    begin: Offset.zero,
                    end: const Offset(0.0, -1.0), 
                  ).animate(animation);

                  return SlideTransition(
                    position: isNewChild ? inAnimation : outAnimation,
                    child: FadeTransition(opacity: animation, child: child),
                  );
                },
                child: Text(
                  _phrases[_phraseIndex],
                  key: ValueKey<int>(_phraseIndex),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
