import 'package:flutter/material.dart';
import 'package:uas_mobile_lanjut/core/constants/app_route.dart';
import 'package:uas_mobile_lanjut/viewmodels/login_viewmodel.dart';
import 'package:uas_mobile_lanjut/widgets/primary_button.dart';
import 'package:uas_mobile_lanjut/widgets/status_dialog.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final LoginViewmodel _viewmodel = LoginViewmodel();

  Future<void> _onSignInPressed() async {
    final isSuccess = await _viewmodel.login(
      email: emailController.text,
      password: passwordController.text,
    );

    if (!mounted) return;

    if (isSuccess) {
      final res = _viewmodel.result!;

      await StatusDialog.showSuccess(
        context,
        title: 'Login Berhasil',
        message: 'Selamat Datang ${res.user?.name ?? 'Pengguna'}',
        buttonText: 'Oke',
        onConfirm: () {
          
        },
      );
    } else {
      await StatusDialog.showError(
        context,
        title: 'Login Gagal',
        message: _viewmodel.errorMessage!,
        buttonText: 'Oke',
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      
      body: SafeArea(
        child: ListenableBuilder(listenable: _viewmodel, builder: (context, _) {
          return Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child:Text(
                    "Sign In",
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
                SizedBox(height: 15,),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Email",
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    SizedBox(height: 15,),
                    TextField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      style: Theme.of(context).textTheme.bodyMedium,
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
                SizedBox(height: 15,),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Password",
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    SizedBox(height: 15,),
                    TextField(
                      controller: passwordController,
                      obscureText: _viewmodel.isObscure,
                      keyboardType: TextInputType.visiblePassword,
                      style: Theme.of(context).textTheme.bodyMedium,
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
                            _viewmodel.isObscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                            size: 20,
                          ),
                          onPressed: (){
                            _viewmodel.toggleObscure();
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
                    SizedBox(height: 3,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Checkbox(
                              value: _viewmodel.isChecked,
                              onChanged: (bool? newValue) {
                                _viewmodel.toggleChecked();
                              },
                            ),
                            SizedBox(width: 2,),
                            Text(
                              'Ingat Saya',
                              style: Theme.of(context).textTheme.bodySmall,
                            )
                          ],
                        ),
                        Text(
                          'Lupa Password?',
                          style: Theme.of(context).textTheme.bodySmall,
                        )
                      ],
                    ),
                    SizedBox(height: 15,),
                    
                    
                    PrimaryButton(
                      text: 'Sign In',
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      isFullWidth: true,
                      isLoading: _viewmodel.isLoading,
                      onPressed: _viewmodel.isLoading ? null : _onSignInPressed,
                      textColor: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ],
                )
              ],
            )
          );
        })
      )
    );
  }
}