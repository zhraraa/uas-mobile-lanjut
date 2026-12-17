import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:uas_mobile_lanjut/core/constants/app_constants.dart';
import 'package:uas_mobile_lanjut/theme/app_sizes.dart';
import 'package:uas_mobile_lanjut/viewmodels/splash_viewmodel.dart';
import 'package:uas_mobile_lanjut/widgets/highlight_text.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  final SplashViewmodel _viewModel = SplashViewmodel();
  late final AnimationController _lottieController;
  bool _hasNavigated = false;
  bool _hasStarted = false;

  @override
  void initState() {
    super.initState();
    _lottieController = AnimationController(vsync: this);
    _viewModel.addListener(_onViewModelChanged);
  }

  void _onViewModelChanged() {
    if (!mounted) return;
    final isCurrent = ModalRoute.of(context)?.isCurrent ?? false;
    if (!isCurrent) return;

    if (!_hasNavigated && mounted && _viewModel.targetRoute != null) {
      _hasNavigated = true;
      Navigator.pushReplacementNamed(context, _viewModel.targetRoute!);
    }
  }

  @override
  void dispose() {
    _lottieController.dispose();
    _viewModel.removeListener(_onViewModelChanged);
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appTitle = AppConstants.appName.isNotEmpty
        ? AppConstants.appName
        : 'Mola Store';

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) {
          return Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                AnimatedSlide(
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOutCubic,
                  offset: _viewModel.showText
                      ? const Offset(0, -0.09)
                      : Offset.zero,
                  child: Lottie.asset(
                    AppConstants.lottieSplash,
                    controller: _lottieController,
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                    onLoaded: (composition) {
                      if (_hasStarted || !mounted) return;
                      _hasStarted = true;

                      _lottieController
                        ..duration = composition.duration
                        ..forward(from: 0);

                      _viewModel.initialize();
                    },
                  ),
                ),

                AnimatedOpacity(
                  duration: const Duration(milliseconds: 500),
                  opacity: _viewModel.showText ? 1.0 : 0.0,
                  child: AnimatedSlide(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeOutCubic,
                    offset: _viewModel.showText
                        ? const Offset(0, 0.22)
                        : const Offset(0, 0.32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        HighlightText(text: appTitle),
                        const SizedBox(height: AppSizes.sm),
                        Text(
                          AppConstants.appTagline,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
