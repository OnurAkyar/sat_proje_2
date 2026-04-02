import 'package:flutter/material.dart';
import 'package:kayip_esya_projesi/core/constans/app_colors.dart';
import 'package:kayip_esya_projesi/screens/auth/login_screen.dart';

void main() {
  runApp(const LostAndFoundApp());
}

class LostAndFoundApp extends StatelessWidget {
  const LostAndFoundApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'YTU Found',
      debugShowCheckedModeBanner: false, // Sağ üstteki çirkin 'DEBUG' etiketini kaldırır
      theme: ThemeData(
        primaryColor: AppColors.primaryDark,
        scaffoldBackgroundColor: AppColors.background,
        // Uygulamanın genel renk şemasını (imleç rengi, buton efektleri vb.) AppColors'a göre ayarlar
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: AppColors.primaryDark,
          secondary: AppColors.primaryDark,
        ),
        // İleride özel bir font (örneğin Google Fonts'tan Poppins veya Roboto) eklersen buraya tanımlayacağız
      ),
      // Uygulama açıldığında kullanıcıyı ilk olarak LoginScreen'e yönlendiriyoruz
      home: LoginScreen(), 
    );
  }
}