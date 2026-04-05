import 'package:flutter/material.dart';
import 'package:kayip_esya_projesi/core/constans/app_colors.dart';
import 'package:kayip_esya_projesi/screens/auth/login_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://aslugbrkseyyhfqzblky.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFzbHVnYnJrc2V5eWhmcXpibGt5Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzUzMzE4NTYsImV4cCI6MjA5MDkwNzg1Nn0.x7lDTZzk016aQ8oICeNsKtGhycxKrtzorQfhpb1FC54',
  );
  runApp(const LostAndFoundApp());
}

class LostAndFoundApp extends StatelessWidget {
  const LostAndFoundApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'YTU Found',
      debugShowCheckedModeBanner: false,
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
