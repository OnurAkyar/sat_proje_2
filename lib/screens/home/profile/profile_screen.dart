import 'package:flutter/material.dart';
import 'package:kayip_esya_projesi/core/constans/app_colors.dart';
import 'package:kayip_esya_projesi/screens/home/item_detail_screen.dart';
import 'package:kayip_esya_projesi/screens/home/profile/edit_profile_screen.dart';
//import 'package:kayip_esya_projesi/screens/home/add_item_screen.dart';
import 'package:kayip_esya_projesi/widgets/lost_item_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _userName = 'Isim Soyisim';
  // Arkadaşların veritabanını (Supabase) bağlayana kadar UI'da göstermelik (mock) ilan verileri
  // Sadece bu kullanıcıya ait olan ilanları simüle eder
  // Veri tipini dynamic yaptık ve detay bilgilerini ekledik
  final List<Map<String, dynamic>> _myItems = [
    {
      'title': 'Anahtar',
      'location': 'EEF Önü',
      'date': '19.01.2026',
      'description':
          'Üzerinde Galatasaray amblemli anahtarlık olan 3\'lü ev anahtarı.',
      'imageUrls': ['https://via.placeholder.com/600x400.png?text=Anahtar+1'],
    },
    {
      'title': 'Cüzdan',
      'location': 'Yemekhane',
      'date': '20.02.2026',
      'description': 'Siyah deri cüzdan. İçinde öğrenci kimliği var.',
      'imageUrls': ['https://via.placeholder.com/600x400.png?text=Cuzdan'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background, // Kırık beyaz arka plan
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                const SizedBox(height: 10),
                // Geri Butonu (Sola hizalı)
                /* Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: AppColors.textMain, size: 28),
                    onPressed: () => Navigator.pop(context), // Önceki ekrana döner
                    padding: const EdgeInsets.only(left: 16),
                  ),
                ), */
                const SizedBox(height: 20),

                // ÜST KISIM: Profil Bilgileri
                Center(
                  child: Column(
                    children: [
                      // Profil Avatarı (Görseldeki gibi gri daire içinde kişi simgesi)
                      CircleAvatar(
                        radius: 65,
                        backgroundColor: Colors.grey[300],
                        child: Icon(
                          Icons.person,
                          size: 85,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 15),
                      // Kullanıcı Adı (Tasarım kodları uygulanmış)
                      Text(
                        _userName, // Artık statik değil, dinamik
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Profil Yönetme Linki (Tıklanabilir GestureDetector)
                      // Profil Yönetme Linki (Tıklanabilir GestureDetector)
                      GestureDetector(
                        onTap: () async {
                          // Düzenleme sayfasına giderken mevcut ismi (currentName) gönderiyoruz
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => EditProfileScreen(
                                currentName: _userName,
                              ), // DEĞİŞEN KISIM BURASI
                            ),
                          );

                          // Eğer kullanıcı kaydet butonuna basıp bir isim döndürdüyse, ekrandaki yazıyı güncelle
                          if (result != null && result is String) {
                            setState(() {
                              _userName = result;
                            });
                          }
                        },
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Profili yönet',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.textMain,
                              ),
                            ),
                            SizedBox(width: 4),
                            Icon(
                              Icons.edit,
                              size: 16,
                              color: AppColors.textMain,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),

                // BÖLÜM BAŞLIĞI: İlanlar (Posta İkonu ve "POSTS" Metni)
                const Divider(
                  thickness: 1.5,
                  color: AppColors.primaryDark,
                  height: 1,
                ), // Yatay çizgi
                const SizedBox(height: 13),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.camera_alt_outlined,
                      color: AppColors.primaryDark,
                      size: 25,
                    ), // Kamera ikonu
                    SizedBox(width: 8),
                    Text(
                      'POSTS',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryDark,
                        letterSpacing: 1.2, // Yazı aralığı
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 13),
                const Divider(
                  thickness: 1.5,
                  color: AppColors.primaryDark,
                  height: 1,
                ),
                const SizedBox(height: 20),

                // ALT KISIM: Paylaşılan İlanlar Listesi
                Expanded(
                  child: _myItems.isEmpty
                      ? const Center(
                          child: Text(
                            'Henüz bir ilan paylaşmadınız.',
                            style: TextStyle(color: Colors.grey),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.only(
                            left: 24.0,
                            right: 24.0,
                            bottom: 100.0,
                          ),
                          itemCount: _myItems.length,
                          itemBuilder: (context, index) {
                            final item = _myItems[index];

                            // KİLİT NOKTA: İlan kartını detay sayfasına yönlendiriyoruz
                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ItemDetailScreen(
                                      title: item['title']!,
                                      location: item['location']!,
                                      date: item['date']!,
                                      description: item['description']!,
                                      imageUrls: List<String>.from(
                                        item['imageUrls'],
                                      ),
                                    ),
                                  ),
                                );
                              },
                              child: LostItemCard(
                                title: item['title']!,
                                location: item['location']!,
                                date: item['date']!,
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
