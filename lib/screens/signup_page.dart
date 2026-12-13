import 'package:flutter/material.dart';
import 'package:uas_mobile_lanjut/core/constants/app_route.dart';
import 'package:uas_mobile_lanjut/viewmodels/register_viewmodel.dart';
import 'package:uas_mobile_lanjut/widgets/primary_button.dart';
import 'package:uas_mobile_lanjut/widgets/status_dialog.dart';
import '../widgets/highlight_text.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController passwordConfirmationController = TextEditingController();

  final RegisterViewmodel _viewModel = RegisterViewmodel();

  Future<void> _onSignUpPressed() async {
    final isSuccess = await _viewModel.register(
      name: nameController.text,
      email: emailController.text,
      phone: phoneController.text,
      password: passwordController.text,
      passwordConfirmation: passwordConfirmationController.text,
    );

    if (!mounted) return;

    if (isSuccess) {
      final res = _viewModel.result!;
      await StatusDialog.showSuccess(
        context,
        title: 'Registrasi Berhasil',
        message: res.message,
        buttonText: 'Oke',
        onConfirm: () {
          Navigator.pushReplacementNamed(context, AppRoutes.login);
        },
      );
    } else {
      await StatusDialog.showError(
        context,
        title: 'Registrasi Gagal',
        message: _viewModel.errorMessage!,
        buttonText: 'Oke',
      );
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    passwordConfirmationController.dispose();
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
            return LayoutBuilder(builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),

                  child: Padding(
                    padding: EdgeInsetsGeometry.directional(start: 36, end: 36, bottom: 36, top: 48),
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
                                  const HighlightText(text: 'Sign Up'),
                                ],
                              ),
                            ),

                            SizedBox(height: 42),
                            
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Nama",
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),

                                SizedBox(height: 6),
                                
                                TextField(
                                  controller: nameController,
                                  keyboardType: TextInputType.text,
                                  style: Theme.of(context).textTheme.labelLarge,
                                  decoration: InputDecoration(
                                    hintText: 'Contoh: Abdul Ghodir',
                                    hintStyle: Theme.of(context).textTheme.bodyMedium,
                                    prefixIcon: Icon(
                                      Icons.person_outline,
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
                                )
                              ],
                            ),

                            SizedBox(height: 18),

                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Email",
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),

                                SizedBox(height: 6),
                                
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
                                )
                              ],
                            ),

                            SizedBox(height: 18),

                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Nomor Telepon",
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),

                                SizedBox(height: 6),
                                
                                TextField(
                                  controller: phoneController,
                                  keyboardType: TextInputType.phone,
                                  style: Theme.of(context).textTheme.labelLarge,
                                  decoration: InputDecoration(
                                    hintText: 'Contoh: 0812345678',
                                    hintStyle: Theme.of(context).textTheme.bodyMedium,
                                    prefixIcon: Icon(
                                      Icons.phone,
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
                                )
                              ],
                            ),

                            SizedBox(height: 18),
                            
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Password",
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                                
                                SizedBox(height: 6),
                                
                                TextField(
                                  controller: passwordController,
                                  keyboardType: TextInputType.visiblePassword,
                                  obscureText: _viewModel.isObscurePassword,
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
                                        _viewModel.isObscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                                        size: 20,
                                      ),
                                      onPressed: () {
                                        _viewModel.togglePasswordVisibility();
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
                              ],
                            ),

                            SizedBox(height: 18),
                            
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Konfirmasi Password",
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                                
                                SizedBox(height: 6),
                                
                                TextField(
                                  controller: passwordConfirmationController,
                                  keyboardType: TextInputType.visiblePassword,
                                  obscureText: _viewModel.isObscurePasswordConfirmation,
                                  style: Theme.of(context).textTheme.labelLarge,
                                  decoration: InputDecoration(
                                    hintText: 'Masukkan Password Kembali',
                                    hintStyle: Theme.of(context).textTheme.bodyMedium,
                                    prefixIcon: Icon(
                                      Icons.lock_outlined,
                                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                                      size: 20,
                                    ),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _viewModel.isObscurePasswordConfirmation ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                                        size: 20,
                                      ),
                                      onPressed: () {
                                        _viewModel.togglePasswordConfirmationVisibility();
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
                              ],
                            ),

                            SizedBox(height: 30),
                            
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                PrimaryButton(
                                  text: 'Sign Up',
                                  onPressed: _viewModel.isLoading ? null : _onSignUpPressed,
                                  padding: EdgeInsets.symmetric(vertical: 14),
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
                            )
                          ],
                        ),

                        SizedBox(height: 10),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,

                          children: [
                            Text(
                              'Sudah punya akun?',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),

                            SizedBox(width: 6),

                            InkWell(
                              onTap: () {
                                Navigator.pushReplacementNamed(context, AppRoutes.login);
                              },

                              child: HighlightText(
                                text: 'Masuk',
                                style: Theme.of(context).textTheme.labelLarge,
                                highlightHeight: 8,
                              )
                            )
                          ],  
                        )
                      ],
                    )
                  ),
                ),
              );
            });
          }
        )
      ),
        ],
      ),
    );
  }
}