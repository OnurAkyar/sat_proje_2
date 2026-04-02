import 'package:flutter/material.dart';
import 'package:kayip_esya_projesi/core/constans/app_colors.dart';
import 'package:kayip_esya_projesi/core/constans/custom_text_field.dart';
//import 'package:kayip_esya_projesi/screens/home/home_screen.dart';
import 'package:kayip_esya_projesi/screens/home/main_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({Key? key}) : super(key: key);

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Ekip arkadaşlarının Supabase işlemlerini yazacağı fonksiyon
  /* void _loginFunc(BuildContext context) {
    // Veritabanı işlemleri başarılı olduktan sonra:
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomeScreen()),
    );
  } */

 void _loginFunc(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MainScreen()), // Burası değişti
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 60),
              // İleride buraya SVG veya PNG logonuzu ekleyebilirsiniz
              Image.asset('assets/logo.png', height: 170,),
              const SizedBox(height: 10),
              /* const Text(
                'LOST N FOUND',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1.5),
              ), */
              const SizedBox(height: 40),
              
              const Text(
                'Öğrenci Girişi',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textMain),
              ),
              const SizedBox(height: 30),

              CustomTextField(
                hintText: 'Öğrenci Maili\n(ör. ogrenci@uni.edu.tr)',
                suffixIcon: Icons.email_outlined,
                controller: emailController,
              ),
              CustomTextField(
                hintText: 'Şifre',
                suffixIcon: Icons.lock_outline,
                isPassword: true,
                controller: passwordController,
              ),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {}, // Şifremi unuttum işlevi
                  child: const Text('Şifremi Unuttum?', style: TextStyle(color: AppColors.textMain)),
                ),
              ),
              const SizedBox(height: 20),

              ElevatedButton(
                // DEĞİŞEN KISIM BURASI:
                onPressed: () => _loginFunc(context), 
                // Alternatif uzun yazım: onPressed: () { _loginFunc(context); }
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryDark,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.0)),
                ),
                child: const Text('Giriş Yap', style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Hesabınız yok mu?', style: TextStyle(color: AppColors.textMain)),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => RegisterScreen()),
                      );
                    },
                    child: const Text(
                      'Hesap Açma Ekranına Git',
                      style: TextStyle(color: AppColors.primaryDark, fontWeight: FontWeight.bold, decoration: TextDecoration.underline),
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