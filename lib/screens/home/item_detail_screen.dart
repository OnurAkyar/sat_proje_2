import 'package:flutter/material.dart';
import 'package:kayip_esya_projesi/core/constans/app_colors.dart'; // Dosya yolunu kendi projenize göre düzenleyin

class ItemDetailScreen extends StatefulWidget {
  // Bu ekran açılırken ilan verilerini parametre olarak alacağız.
  // Gerçek veritabanı (Supabase) bağlanana kadar mock veri göndermek için constructor'ı böyle kurduk.
  final List<String> imageUrls;
  final String title;
  final String location;
  final String date;
  final String description;

  const ItemDetailScreen({
    Key? key,
    required this.imageUrls,
    required this.title,
    required this.location,
    required this.date,
    required this.description,
  }) : super(key: key);

  @override
  State<ItemDetailScreen> createState() => _ItemDetailScreenState();
}

class _ItemDetailScreenState extends State<ItemDetailScreen> {
  // Fotoğrafları kaydırmak için controller
  final PageController _pageController = PageController();
  int _currentPage = 0; // O an açık olan fotoğrafın index'i

  @override
  void dispose() {
    _pageController.dispose(); // Bellek sızıntısını önlemek için kapatıyoruz
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent, // Arka planla birleşsin
        elevation: 0, // Gölge yok
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.primaryDark),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.title, // İlan başlığı AppBar'da da görünsün
          style: const TextStyle(color: AppColors.primaryDark, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          // 1. ÜST KISIM: Kaydırılabilir Fotoğraflar (Sketch'teki gibi)
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.35, // Ekranın %35'ini kaplasın
            child: Stack(
              children: [
                // Fotoğraf Galerisi
                PageView.builder(
                  controller: _pageController,
                  itemCount: widget.imageUrls.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index; // Sayfa değişince index'i güncelle
                    });
                  },
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 4)),
                        ],
                        image: DecorationImage(
                          // NOT: Şu an mock veri olduğu için placeholder resim kullanıyoruz.
                          // Supabase bağlandığında NetworkImage kullanılacak.
                          image: NetworkImage(widget.imageUrls[index]),
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
                
                // Sketch'teki İleri/Geri Okları
                if (widget.imageUrls.length > 1) ...[
                  // Sol (Geri) Ok
                  Positioned(
                    left: 20,
                    top: 0,
                    bottom: 0,
                    child: Center(
                      child: Container(
                        decoration: BoxDecoration(color: Colors.white70, shape: BoxShape.circle),
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back_ios, color: AppColors.primaryDark, size: 24),
                          onPressed: () {
                            if (_currentPage > 0) {
                              _pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
                            }
                          },
                        ),
                      ),
                    ),
                  ),
                  // Sağ (İleri) Ok
                  Positioned(
                    right: 20,
                    top: 0,
                    bottom: 0,
                    child: Center(
                      child: Container(
                        decoration: BoxDecoration(color: Colors.white70, shape: BoxShape.circle),
                        child: IconButton(
                          icon: const Icon(Icons.arrow_forward_ios, color: AppColors.primaryDark, size: 24),
                          onPressed: () {
                            if (_currentPage < widget.imageUrls.length - 1) {
                              _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
                            }
                          },
                        ),
                      ),
                    ),
                  ),
                ],

                // Fotoğraf İndikatörleri (Noktalar)
                Positioned(
                  bottom: 15,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      widget.imageUrls.length,
                      (index) => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          // Aktif nokta koyu, diğerleri açık renk
                          color: _currentPage == index ? AppColors.primaryDark : Colors.white70,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // 2. ORTA KISIM: İlan Bilgileri (Scroll edilebilir)
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Sketch'teki İsim, Konum, Tarih kısımları
                  _buildDetailRow(Icons.text_fields_outlined, "Eşya Adı", widget.title),
                  const SizedBox(height: 16),
                  _buildDetailRow(Icons.location_on_outlined, "Konum", widget.location),
                  const SizedBox(height: 16),
                  _buildDetailRow(Icons.calendar_today_outlined, "Tarih", widget.date),
                  
                  const SizedBox(height: 24),
                  const Divider(thickness: 1, color: Colors.grey),
                  const SizedBox(height: 24),

                  // Sketch'teki Açıklama kısmı
                  const Text(
                    "Açıklama",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primaryDark),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.description,
                    style: const TextStyle(fontSize: 16, color: AppColors.textMain, height: 1.5), // height ile satır arası boşluk bıraktık
                  ),
                  
                  // En alttaki sabit butonun üstüne gelmemesi için ekstra boşluk
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),

      // 3. ALT KISIM: Sabit "Mesaj At" Butonu (Sketch'teki gibi)
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5)),
            ],
          ),
          child: ElevatedButton.icon(
            onPressed: () {
              // TODO: Mesajlaşma ekranına yönlendirme
              print("Navigate to messaging screen");
            },
            icon: const Icon(Icons.message_outlined, color: Colors.white),
            label: const Text(
              "Mesaj At",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryDark,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.0)),
            ),
          ),
        ),
      ),
    );
  }

  // Detay satırlarını oluşturmak için yardımcı widget fonksiyonu
  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primaryDark, size: 24),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textMain),
            ),
          ],
        ),
      ],
    );
  }
}