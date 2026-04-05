import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:kayip_esya_projesi/core/constans/app_colors.dart';
import 'package:kayip_esya_projesi/core/constans/custom_text_field.dart';

class RegisterScreen extends StatefulWidget {
  RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController passwordConfirmController =
      TextEditingController();

  String errorMessage = "";
  bool _isLoading = false;

  Future<void> _registerFunc() async {
    // 1. BOŞ ALAN KONTROLÜ
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty ||
        passwordConfirmController.text.isEmpty) {
      setState(() {
        errorMessage = 'Lütfen tüm alanları doldurun!';
      });
      return;
    }

    // 2. ŞİFRE EŞLEŞME KONTROLÜ
    if (passwordController.text != passwordConfirmController.text) {
      setState(() {
        errorMessage = 'Şifreler birbiriyle uyuşmuyor!';
      });
      return;
    }

    if (!emailController.text.trim().endsWith('yildiz.edu.tr')) {
      setState(() {
        errorMessage = 'Lütfen sadece yildiz.edu.tr uzantılı mail kullanın!';
      });
      return;
    }

    setState(() {
      errorMessage = "";
      _isLoading = true;
    });

    // Klavyeyi ekrandan kapat (kullanıcı deneyimi için önemli)
    FocusScope.of(context).unfocus();

    try {
      await Supabase.instance.client.auth.signUp(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
        data: {'full_name': nameController.text.trim()},
      );

      if (mounted) {
        // Başarı mesajı göster
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Hesabınız başarıyla oluşturuldu! Giriş yapabilirsiniz.',
            ),
            backgroundColor: Colors.green,
          ),
        );

        // Kayıt ekranını kapatıp Giriş (Login) ekranına geri dön
        Navigator.pop(context);
      }
    } on AuthException catch (e) {
      if (mounted) {
        setState(() {
          errorMessage = e.message;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          errorMessage = 'Kayıt yapılamadı. Beklenmeyen bir hata oluştu.';
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Yeni Öğrenci Kaydı\nHesap Aç',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  height: 1.3,
                  color: AppColors.textMain,
                ),
              ),
              const SizedBox(height: 40),

              CustomTextField(
                hintText: 'İsim Soyisim',
                controller: nameController,
              ),
              //CustomTextField(hintText: 'Öğrenci Numarası', controller: studentIdController),
              CustomTextField(
                hintText: 'Öğrenci Mail Adresi\n(ör. ogrenci@uni.edu.tr)',
                controller: emailController,
              ),
              CustomTextField(
                hintText: 'Şifre',
                isPassword: true,
                controller: passwordController,
              ),
              CustomTextField(
                hintText: 'Şifre Tekrar',
                isPassword: true,
                controller: passwordConfirmController,
              ),

              const SizedBox(height: 20),

              // 3. KİLİT NOKTA: Eğer hata mesajı boş değilse ekranda ortalı ve kırmızı şekilde göster
              if (errorMessage.isNotEmpty) ...[
                Text(
                  errorMessage,
                  style: const TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
              ],

              ElevatedButton(
                onPressed: _isLoading ? null : _registerFunc,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryDark,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24.0),
                  ),
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Text(
                        'Hesap Aç',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Zaten hesabınız var mı?',
                    style: TextStyle(color: AppColors.textMain),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      'Giriş Yap',
                      style: TextStyle(
                        color: AppColors.primaryDark,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
