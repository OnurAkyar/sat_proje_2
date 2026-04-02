import 'package:flutter/material.dart';
import 'package:kayip_esya_projesi/core/constans/app_colors.dart';

class EditProfileScreen extends StatefulWidget {
  final String currentName;

  const EditProfileScreen({Key? key, required this.currentName})
    : super(key: key);

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _nameController;
  final TextEditingController _emailController = TextEditingController(
    text: "ogrenci@yildiz.edu.tr",
  );

  // Şifreler için yeni controller'lar
  final TextEditingController _oldPasswordController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    // Dışarıdan gelen mevcut ismi controller'ın içine yerleştiriyoruz
    _nameController = TextEditingController(text: widget.currentName);
  }

  // Şifre Değiştirme Menüsü (Alttan açılan Bottom Sheet)
  // Şifre Değiştirme Menüsü
  void _showPasswordChangeModal() {
    // Menü açıldığında eski yazılanları temizle
    _oldPasswordController.clear();
    _newPasswordController.clear();
    _confirmPasswordController.clear();

    // Hata mesajını tutacağımız değişken
    String errorMessage = "";

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        // KİLİT NOKTA: Menü içindeki değişiklikleri anında ekrana yansıtmak için StatefulBuilder kullanıyoruz
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                left: 24,
                right: 24,
                top: 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Şifre Değiştir',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryDark,
                    ),
                  ),
                  const SizedBox(height: 20),

                  _buildPasswordField('Mevcut Şifre', _oldPasswordController),
                  const SizedBox(height: 16),
                  _buildPasswordField('Yeni Şifre', _newPasswordController),
                  const SizedBox(height: 16),
                  _buildPasswordField(
                    'Yeni Şifre (Tekrar)',
                    _confirmPasswordController,
                  ),

                  // EĞER HATA MESAJI VARSA KIRMIZI YAZIYLA EKRANDA GÖSTER
                  if (errorMessage.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Text(
                      errorMessage,
                      style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                  const SizedBox(height: 24),

                  ElevatedButton(
                    onPressed: () {
                      // 1. Boş Alan Kontrolü
                      if (_oldPasswordController.text.isEmpty ||
                          _newPasswordController.text.isEmpty ||
                          _confirmPasswordController.text.isEmpty) {
                        // setModalState kullanarak sadece bu menünün içini güncelliyoruz
                        setModalState(() {
                          errorMessage = 'Lütfen tüm alanları doldurun!';
                        });
                        return; // İşlemi durdur
                      }

                      // 2. Mevcut Şifre Kontrolü (123456 ile test)
                      if (_oldPasswordController.text != "123456") {
                        setModalState(() {
                          errorMessage = 'Mevcut şifrenizi yanlış girdiniz!';
                        });
                        return;
                      }

                      // 3. Yeni Şifre Uyuşmazlığı
                      if (_newPasswordController.text !=
                          _confirmPasswordController.text) {
                        setModalState(() {
                          errorMessage = 'Yeni şifreler birbiriyle uyuşmuyor!';
                        });
                        return;
                      }

                      // --- HATA YOKSA (BAŞARILI) ---

                      // Başarı SnackBar'ı ana ekranda (menü kapandıktan sonra) görüneceği için sorun olmaz
                      final messenger = ScaffoldMessenger.of(context);

                      Navigator.pop(context); // Şifre menüsünü kapat

                      messenger.showSnackBar(
                        const SnackBar(
                          content: Text('Şifreniz başarıyla güncellendi!'),
                          backgroundColor: Colors.green,
                        ),
                      );

                      // Profili Düzenle sayfasını kapat ve ana Profil ekranına dön (İsmi de yollayarak)
                     // Navigator.pop(context, _nameController.text);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryDark,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24.0),
                      ),
                    ),
                    child: const Text(
                      'Şifreyi Güncelle',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // TextField'ı güncelleyip controller parametresi ekledik
  Widget _buildPasswordField(
    String hintText,
    TextEditingController controller,
  ) {
    return TextField(
      controller: controller, // Controller bağlandı
      obscureText: true,
      decoration: InputDecoration(
        hintText: hintText,
        filled: true,
        fillColor: Colors.transparent,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16.0,
          horizontal: 20.0,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.0),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.0),
          borderSide: const BorderSide(
            color: AppColors.primaryDark,
            width: 2.0,
          ),
        ),
      ),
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
              const SizedBox(height: 20),
              // Geri Butonu
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  icon: const Icon(
                    Icons.close_rounded,
                    color: AppColors.primaryDark,
                    size: 30,
                  ),
                  onPressed: () => Navigator.pop(context),
                  padding: EdgeInsets.zero,
                  alignment: Alignment.centerLeft,
                ),
              ),
              const SizedBox(height: 10),

              const Text(
                'Profili Düzenle',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryDark,
                ),
              ),
              const SizedBox(height: 30),

              // Profil İkonu
              Center(
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.grey[300],
                  child: Icon(Icons.person, size: 60, color: Colors.grey[600]),
                ),
              ),
              const SizedBox(height: 40),

              // İSİM DEĞİŞTİRME (Aktif)
              const Text(
                'İsim Soyisim',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textMain,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.transparent,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 16.0,
                    horizontal: 20.0,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16.0),
                    borderSide: BorderSide(color: Colors.grey.shade400),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16.0),
                    borderSide: const BorderSide(
                      color: AppColors.primaryDark,
                      width: 2.0,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // MAİL ADRESİ (Değiştirilemez - readOnly)
              const Text(
                'Öğrenci Mail Adresi',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textMain,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _emailController,
                readOnly: true, // KİLİT NOKTA: Yazı yazılamaz
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors
                      .grey
                      .shade200, // Değiştirilemediğini belli etmek için gri arka plan
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 16.0,
                    horizontal: 20.0,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16.0),
                    borderSide: BorderSide.none,
                  ), // Kenarlık yok
                ),
                style: const TextStyle(color: Colors.grey), // Yazı rengi de gri
              ),
              const SizedBox(height: 30),

              // ŞİFRE DEĞİŞTİR BUTONU
              OutlinedButton.icon(
                onPressed: _showPasswordChangeModal,
                icon: const Icon(
                  Icons.lock_outline,
                  color: AppColors.primaryDark,
                ),
                label: const Text(
                  'Şifre Değiştir',
                  style: TextStyle(
                    color: AppColors.primaryDark,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: const BorderSide(
                    color: AppColors.primaryDark,
                    width: 2,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // KAYDET BUTONU
              ElevatedButton(
                onPressed: () {
                  // Geri dönerken TextField'daki yeni ismi ProfileScreen'e yolluyoruz
                  Navigator.pop(context, _nameController.text);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryDark,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24.0),
                  ),
                ),
                child: const Text(
                  'Değişiklikleri Kaydet',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
