import 'package:flutter/material.dart';
import 'package:uas_mobile_lanjut/services/auth_service.dart';
import 'package:uas_mobile_lanjut/widgets/primary_button.dart';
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
  
  bool _isObscurePassword = true;
  bool _isObscurePasswordConfirmation = true;
  bool isLoading = false;

  final AuthService authService = AuthService();

  Future<void> register() async {
    if (
      nameController.text.isEmpty || 
      emailController.text.isEmpty || 
      phoneController.text.isEmpty || 
      passwordController.text.isEmpty || 
      passwordConfirmationController.text.isEmpty
    ) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Semua field wajib diisi',
          ),
        ),
      );

      return;
    }

    if (passwordController.text != passwordConfirmationController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Password tidak cocok',
          ),
        ),
      );

      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final data = await authService.register(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        password: passwordController.text,
        passwordConfirmation: passwordConfirmationController.text,
      );

      final dataUser = data['data']['user'];

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${data['message']} - Nama: ${dataUser['name']} - Email: ${dataUser['email']} - Role: ${dataUser['role']}'
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString().replaceFirst('Exception: ', ''),
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    passwordConfirmationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,

      body: SafeArea(
        child: LayoutBuilder(builder: (context, constraints) {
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
                          child: HighlightText(text: 'Sign Up')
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
                              "Password",
                              style: Theme.of(context).textTheme.labelLarge,
                            ),
                            
                            SizedBox(height: 6),
                            
                            TextField(
                              controller: passwordController,
                              keyboardType: TextInputType.visiblePassword,
                              obscureText: _isObscurePassword,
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
                                    _isObscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                                    size: 20,
                                  ),
                                  onPressed: (){
                                    setState(() {
                                      _isObscurePassword = !_isObscurePassword;
                                    });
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
                              obscureText: _isObscurePasswordConfirmation,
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
                                    _isObscurePasswordConfirmation ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                                    size: 20,
                                  ),
                                  onPressed: (){
                                    setState(() {
                                      _isObscurePasswordConfirmation = !_isObscurePasswordConfirmation;
                                    });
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
                        
                        PrimaryButton(
                          text: 'Sign Up',
                          onPressed: () {
                            isLoading ? null : register();
                          },

                          padding: EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: Theme.of(context).colorScheme.primary,
                          textColor: Theme.of(context).colorScheme.onPrimary,
                          isLoading: isLoading,
                          isFullWidth: true,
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
                            // Navigator.pushReplacementNamed(context, '/login');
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
        })
      )
    );
  }
}