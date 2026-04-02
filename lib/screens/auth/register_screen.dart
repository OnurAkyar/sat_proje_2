import 'package:flutter/material.dart';
import 'package:kayip_esya_projesi/core/constans/app_colors.dart';
import 'package:kayip_esya_projesi/core/constans/custom_text_field.dart';

class RegisterScreen extends StatefulWidget {
  RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController nameController = TextEditingController();
  //final TextEditingController studentIdController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController passwordConfirmController = TextEditingController();

  String errorMessage = "";
  
  // Ekip arkadaşlarının Supabase işlemlerini yazacağı fonksiyon
  void _registerFunc() {
    // 1. BOŞ ALAN KONTROLÜ
    if (nameController.text.isEmpty ||
        //studentIdController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty ||
        passwordConfirmController.text.isEmpty) {
      setState(() {
        errorMessage = 'Lütfen tüm alanları doldurun!';
      });
      return; // İşlemi durdur
    }

    // 2. ŞİFRE EŞLEŞME KONTROLÜ
    if (passwordController.text != passwordConfirmController.text) {
      setState(() {
        errorMessage = 'Şifreler birbiriyle uyuşmuyor!';
      });
      return; // İşlemi durdur
    }

    // --- SUPABASE BAĞLANANA KADAR GEÇERLİ BAŞARILI SENARYO ---

    setState(() {
      errorMessage = "";
    });

    // Klavyeyi ekrandan kapat (kullanıcı deneyimi için önemli)
    FocusScope.of(context).unfocus();

    // Başarı mesajı göster
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Hesabınız başarıyla oluşturuldu! Giriş yapabilirsiniz.'),
        backgroundColor: Colors.green,
      ),
    );

    // Kayıt ekranını kapatıp Giriş (Login) ekranına geri dön
    Navigator.pop(context);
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
                  style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 14),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16), // Hata yazısı ile buton arası boşluk
              ],

              ElevatedButton(
                onPressed: _registerFunc, // Artık context göndermemize gerek yok, kendi context'ini kullanıyor
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryDark,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.0)),
                ),
                child: const Text(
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
