import 'dart:io'; // Dosya (File) işlemleri için gerekli
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart'; // Eklediğimiz paket
import 'package:kayip_esya_projesi/core/constans/app_colors.dart';

class AddItemScreen extends StatefulWidget {
  const AddItemScreen({Key? key}) : super(key: key);

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  // Seçilen fotoğrafı tutacağımız değişken
  File? _selectedImage;

  // ImagePicker nesnemiz
  final ImagePicker _picker = ImagePicker();

  // Fotoğraf çekme veya seçme fonksiyonu
  Future<void> _pickImage(ImageSource source) async {
    Navigator.pop(context); // Önce alttan açılan o menüyü kapat
    try {
      // Kamerayı veya Galeriyi aç
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        imageQuality:
            70, // Yüksek boyutlu fotoğrafları sıkıştırarak performansı artırır
      );

      if (pickedFile != null) {
        setState(() {
          _selectedImage = File(
            pickedFile.path,
          ); // Seçilen resmi UI'a yansıtmak için state'e atıyoruz
        });
      }
    } catch (e) {
      print("Fotoğraf seçilirken hata oluştu veya izin verilmedi: $e");
      // TODO: Kullanıcıya "Lütfen ayarlardan izin verin" diye bir uyarı (SnackBar) gösterilebilir.
    }
  }

  // Fotoğraf kutusuna tıklanınca alttan açılan seçim menüsü
  void _showImageSourceActionSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Sadece içeriği kadar yer kapla
              children: [
                const Text(
                  'Fotoğraf Ekle',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryDark,
                  ),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(
                    Icons.camera_alt_outlined,
                    color: AppColors.textMain,
                    size: 28,
                  ),
                  title: const Text(
                    'Kameradan Çek',
                    style: TextStyle(fontSize: 16),
                  ),
                  onTap: () => _pickImage(ImageSource.camera),
                ),
                ListTile(
                  leading: const Icon(
                    Icons.photo_library_outlined,
                    color: AppColors.textMain,
                    size: 28,
                  ),
                  title: const Text(
                    'Galeriden Seç',
                    style: TextStyle(fontSize: 16),
                  ),
                  onTap: () => _pickImage(ImageSource.gallery),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primaryDark,
              onPrimary: Colors.white,
              onSurface: AppColors.textMain,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _dateController.text =
            "${picked.day.toString().padLeft(2, '0')}.${picked.month.toString().padLeft(2, '0')}.${picked.year}";
      });
    }
  }

  void _submitItem() {
    print("Başlık: ${_titleController.text}");
    print("Fotoğraf Seçildi mi?: ${_selectedImage != null}");
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),
                  /* Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: const Icon(
                        Icons.arrow_back,
                        color: AppColors.textMain,
                        size: 28,
                      ),
                      onPressed: () => Navigator.pop(context),
                      padding: EdgeInsets.zero,
                      alignment: Alignment.centerLeft,
                    ),
                  ), */
                  const SizedBox(height: 20),

                  // DİNAMİK FOTOĞRAF KUTUSU
                  Center(
                    child: GestureDetector(
                      onTap:
                          _showImageSourceActionSheet, // Tıklanınca menüyü aç
                      child: Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          color: AppColors.textFieldFill,
                          borderRadius: BorderRadius.circular(24.0),
                          border: Border.all(color: Colors.grey.shade300),
                          // Eğer fotoğraf seçilmişse arka plan resmi olarak ayarla
                          image: _selectedImage != null
                              ? DecorationImage(
                                  image: FileImage(_selectedImage!),
                                  fit: BoxFit
                                      .cover, // Kutunun içine taşırmadan doldurur
                                )
                              : null,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        // Eğer fotoğraf henüz YÜKLENMEDİYSE ortadaki "+" ikonunu ve yazıyı göster
                        child: _selectedImage == null
                            ? const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.add,
                                    size: 40,
                                    color: AppColors.textMain,
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    'Fotoğraf ekle',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: AppColors.textMain,
                                    ),
                                  ),
                                ],
                              )
                            : null, // Fotoğraf varsa içini boş bırakıyoruz (resim görünecek)
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),

                  _buildInputField(
                    hintText: 'Başlık: Örn. Anahtar',
                    controller: _titleController,
                  ),
                  const SizedBox(height: 16),
                  _buildInputField(
                    hintText: 'Konum',
                    controller: _locationController,
                    prefixIcon: Icons.location_on_outlined,
                  ),
                  const SizedBox(height: 16),
                  _buildInputField(
                    hintText: 'Tarih',
                    controller: _dateController,
                    prefixIcon: Icons.calendar_today_outlined,
                    readOnly: true,
                    onTap: () => _selectDate(context),
                  ),
                  const SizedBox(height: 16),
                  _buildInputField(
                    hintText: 'Açıklama',
                    controller: _descriptionController,
                    maxLines: 5,
                  ),
                  const SizedBox(height: 30),

                  ElevatedButton(
                    onPressed: _submitItem,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryDark,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24.0),
                      ),
                    ),
                    child: const Text(
                      'İlanı Paylaş',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 120),
                ],
              ),
            ),

            // Custom Bottom Navigation Bar
/*             Positioned(
              bottom: 30,
              left: 24,
              right: 24,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 30,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(40),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.home_outlined,
                        size: 30,
                        color: AppColors.textMain,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Container(
                      decoration: const BoxDecoration(
                        color: AppColors.primaryDark,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: const Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 30,
                        ),
                        onPressed: () {},
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.person_outline,
                        size: 30,
                        color: AppColors.textMain,
                      ),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ), */
          ],
        ),
      ),
    );
  }

  Widget _buildInputField({
    required String hintText,
    required TextEditingController controller,
    IconData? prefixIcon,
    int maxLines = 1,
    bool readOnly = false,
    VoidCallback? onTap,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      readOnly: readOnly,
      onTap: onTap,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: AppColors.textMain, fontSize: 16),
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, color: AppColors.textMain)
            : null,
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
        enabledBorder: OutlineInputBorder(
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
}
