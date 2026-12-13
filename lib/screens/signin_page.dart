import 'package:flutter/material.dart';
import 'package:uas_mobile_lanjut/core/constants/app_route.dart';
import 'package:uas_mobile_lanjut/viewmodels/login_viewmodel.dart';
import 'package:uas_mobile_lanjut/widgets/primary_button.dart';
import 'package:uas_mobile_lanjut/widgets/status_dialog.dart';
import '../widgets/highlight_text.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final LoginViewmodel _viewModel = LoginViewmodel();

  Future<void> _onSignInPressed() async {
    final isSuccess = await _viewModel.login(
      email: emailController.text,
      password: passwordController.text,
    );

    if (!mounted) return;

    if (isSuccess) {
      final res = _viewModel.result!;

      await StatusDialog.showSuccess(
        context,
        title: 'Login Berhasil',
        message: 'Selamat Datang ${res.user?.name ?? 'Pengguna'}',
        buttonText: 'Oke',
        onConfirm: () {
          Navigator.pushNamed(context, AppRoutes.home);
        },
      );
    } else {
      await StatusDialog.showError(
        context,
        title: 'Login Gagal',
        message: _viewModel.errorMessage ?? 'Login gagal.',
        buttonText: 'Oke',
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            child: IgnorePointer(
              child: Image.asset(
                'assets/decorations/top.png',
                width: 220,
                cacheWidth: 440,
                opacity: const AlwaysStoppedAnimation(0.55),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: IgnorePointer(
              child: Image.asset(
                'assets/decorations/bottom.png',
                width: 240,
                cacheWidth: 480,
                opacity: const AlwaysStoppedAnimation(0.55),
              ),
            ),
          ),
          SafeArea(
            child: ListenableBuilder(
              listenable: _viewModel,
              builder: (context, _) {
                return LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight,
                        ),
                        child: Padding(
                          padding: const EdgeInsetsGeometry.directional(
                            start: 36,
                            end: 36,
                            bottom: 36,
                            top: 48,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Center(
                                    child: Stack(
                                      clipBehavior: Clip.none,
                                      children: [
                                        Positioned(
                                          top: -16,
                                          left: -24,
                                          child: Transform.rotate(
                                            angle: -0.65,
                                            child: Image.asset(
                                              'assets/decorations/burst.png',
                                              width: 30,
                                              cacheWidth: 100,
                                            ),
                                          ),
                                        ),
                                        const HighlightText(text: 'Sign In'),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 42),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Email",
                                        style: Theme.of(context).textTheme.labelLarge,
                                      ),
                                      const SizedBox(height: 6),
                                      TextField(
                                        controller: emailController,
                                        keyboardType: TextInputType.emailAddress,
                                        style: Theme.of(context).textTheme.labelLarge,
                                        decoration: InputDecoration(
                                          hintText: 'sample@gmail.com',
                                          hintStyle: Theme.of(context).textTheme.bodyMedium,
                                          prefixIcon: Icon(
                                            Icons.mail_outline,
                                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                                            size: 20,
                                          ),
                                          filled: true,
                                          fillColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide.none,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 18),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Password",
                                        style: Theme.of(context).textTheme.labelLarge,
                                      ),
                                      const SizedBox(height: 6),
                                      TextField(
                                        controller: passwordController,
                                        obscureText: _viewModel.isObscure,
                                        keyboardType: TextInputType.visiblePassword,
                                        style: Theme.of(context).textTheme.labelLarge,
                                        decoration: InputDecoration(
                                          hintText: 'Masukkan Password',
                                          hintStyle: Theme.of(context).textTheme.bodyMedium,
                                          prefixIcon: Icon(
                                            Icons.lock_outlined,
                                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                                            size: 20,
                                          ),
                                          suffixIcon: IconButton(
                                            icon: Icon(
                                              _viewModel.isObscure
                                                  ? Icons.visibility_off_outlined
                                                  : Icons.visibility_outlined,
                                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                                              size: 20,
                                            ),
                                            onPressed: () {
                                              _viewModel.toggleObscure();
                                            },
                                          ),
                                          filled: true,
                                          fillColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide.none,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                    ],
                                  ),
                                  const SizedBox(height: 30),
                                  Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      PrimaryButton(
                                        text: 'Sign In',
                                        onPressed: _viewModel.isLoading ? null : _onSignInPressed,
                                        padding: const EdgeInsets.symmetric(vertical: 14),
                                        backgroundColor: Theme.of(context).colorScheme.primary,
                                        textColor: Theme.of(context).colorScheme.onPrimary,
                                        isLoading: _viewModel.isLoading,
                                        isFullWidth: true,
                                      ),
                                      Positioned(
                                        right: -10,
                                        bottom: -14,
                                        child: IgnorePointer(
                                          child: Transform.rotate(
                                            angle: 2,
                                            child: Image.asset(
                                              'assets/decorations/swoosh.png',
                                              width: 32,
                                              cacheWidth: 100,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    'Belum punya akun?',
                                    style: Theme.of(context).textTheme.bodyMedium,
                                  ),
                                  const SizedBox(width: 6),
                                  InkWell(
                                    onTap: () {
                                      Navigator.pushReplacementNamed(context, AppRoutes.register);
                                    },
                                    child: HighlightText(
                                      text: 'Daftar',
                                      style: Theme.of(context).textTheme.labelLarge,
                                      highlightHeight: 8,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}