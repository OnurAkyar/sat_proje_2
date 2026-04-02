/* import 'package:flutter/material.dart';
import 'package:kayip_esya_projesi/core/constans/app_colors.dart';
//import 'package:kayip_esya_projesi/screens/home/add_item_screen.dart';
//import 'package:kayip_esya_projesi/screens/home/profile/profile_screen.dart';
import 'package:kayip_esya_projesi/widgets/lost_item_card.dart';
import 'search/search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Arka plancı arkadaşların veritabanından çekeceği ana liste (Şimdilik Mock Data)
  final List<Map<String, String>> _allItems = [
    {'title': 'Anahtar', 'location': 'EEF Önü', 'date': '19.01.2026'},
    {'title': 'Cüzdan', 'location': 'Yemekhane', 'date': '20.02.2026'},
    {'title': 'Kart', 'location': 'Kütüphane', 'date': '21.02.2026'},
    {'title': 'Telefon', 'location': 'Kantın', 'date': '15.01.2026'},
    {'title': 'Anahtar', 'location': 'Spor Salonu', 'date': '25.02.2026'},
  ];

  // Ekranda gösterilecek olan filtrelenmiş ve sıralanmış liste
  List<Map<String, String>> _displayedItems = [];

  // Seçili Filtre ve Sıralama Durumları
  String _selectedCategory = 'Hepsi';
  String _selectedSort = 'En Yeni'; // 'En Yeni' veya 'En Eski'

  @override
  void initState() {
    super.initState();
    _applyFiltersAndSort(); // Ekran açıldığında listeyi hazırla
  }

  // Tarih metnini (GG.AA.YYYY) DateTime objesine çeviren yardımcı fonksiyon
  DateTime _parseDate(String dateStr) {
    final parts = dateStr.split('.');
    if (parts.length == 3) {
      return DateTime(
        int.parse(parts[2]),
        int.parse(parts[1]),
        int.parse(parts[0]),
      );
    }
    return DateTime.now(); // Hatalı format varsa bugünü baz al
  }

  // Filtreleme ve Sıralama işlemlerini ana listeye uygulayan fonksiyon
  void _applyFiltersAndSort() {
    setState(() {
      // 1. Önce Filtrele
      if (_selectedCategory == 'Hepsi') {
        _displayedItems = List.from(_allItems);
      } else {
        _displayedItems = _allItems
            .where((item) => item['title'] == _selectedCategory)
            .toList();
      }

      // 2. Sonra Sırala
      _displayedItems.sort((a, b) {
        DateTime dateA = _parseDate(a['date']!);
        DateTime dateB = _parseDate(b['date']!);

        if (_selectedSort == 'En Yeni') {
          return dateB.compareTo(dateA); // Yeniden eskiye
        } else {
          return dateA.compareTo(dateB); // Eskiden yeniye
        }
      });
    });
  }

  // Filtreleme Menüsü (Aşağıdan açılır)
  void _showFilterModal() {
    final categories = [
      'Hepsi',
      'Anahtar',
      'Cüzdan',
      'Kart',
      'Telefon',
      'Kimlik kartı',
    ];

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Kategori Filtresi',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryDark,
                ),
              ),
              const Divider(),
              ...categories.map((category) {
                return RadioListTile<String>(
                  title: Text(category),
                  value: category,
                  groupValue: _selectedCategory,
                  activeColor: AppColors.primaryDark,
                  onChanged: (value) {
                    _selectedCategory = value!;
                    _applyFiltersAndSort(); // Filtreyi uygula
                    Navigator.pop(context); // Menüyü kapat
                  },
                );
              }).toList(),
            ],
          ),
        );
      },
    );
  }

  // Sıralama Menüsü (Aşağıdan açılır)
  void _showSortModal() {
    final sortOptions = ['En Yeni', 'En Eski'];

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'İlanları Sırala',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryDark,
                ),
              ),
              const Divider(),
              ...sortOptions.map((option) {
                return RadioListTile<String>(
                  title: Text(option),
                  value: option,
                  groupValue: _selectedSort,
                  activeColor: AppColors.primaryDark,
                  onChanged: (value) {
                    _selectedSort = value!;
                    _applyFiltersAndSort(); // Sıralamayı uygula
                    Navigator.pop(context); // Menüyü kapat
                  },
                );
              }).toList(),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                const SizedBox(height: 20),
                // Logo Kısmı
                const Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.inventory_2_outlined,
                        size: 40,
                        color: AppColors.textMain,
                      ),
                      Text(
                        'LOST N FOUND',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Sahte Arama Çubuğu
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SearchScreen(),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24.0),
                        border: Border.all(color: Colors.grey.shade400),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Search for ...',
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 16,
                            ),
                          ),
                          const Icon(Icons.search, color: AppColors.textMain),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Filtrele ve Sırala Butonları
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OutlinedButton.icon(
                        onPressed: _showFilterModal, // Modal'ı tetikler
                        icon: const Icon(
                          Icons.filter_alt_outlined,
                          color: AppColors.textMain,
                        ),
                        label: Text(
                          _selectedCategory == 'Hepsi'
                              ? 'Filtrele'
                              : _selectedCategory,
                          style: const TextStyle(color: AppColors.textMain),
                        ),
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          side: BorderSide(
                            color: _selectedCategory == 'Hepsi'
                                ? Colors.grey.shade400
                                : AppColors.primaryDark,
                            width: _selectedCategory == 'Hepsi' ? 1 : 2,
                          ),
                        ),
                      ),
                      OutlinedButton.icon(
                        onPressed: _showSortModal, // Modal'ı tetikler
                        label: Text(
                          _selectedSort,
                          style: const TextStyle(color: AppColors.textMain),
                        ),
                        icon: const Icon(
                          Icons.swap_vert,
                          color: AppColors.textMain,
                        ),
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          side: BorderSide(color: Colors.grey.shade400),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Dinamik İlan Listesi
                Expanded(
                  child: _displayedItems.isEmpty
                      ? const Center(
                          child: Text(
                            'Bu kategoriye ait ilan bulunamadı.',
                            style: TextStyle(color: Colors.grey),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.only(
                            left: 24.0,
                            right: 24.0,
                            bottom: 100.0,
                          ),
                          itemCount: _displayedItems.length,
                          itemBuilder: (context, index) {
                            final item = _displayedItems[index];
                            return LostItemCard(
                              title: item['title']!,
                              location: item['location']!,
                              date: item['date']!,
                            );
                          },
                        ),
                ),
              ],
            ),
/* 
            // Custom Bottom Navigation Bar
            Positioned(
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
                        color: AppColors.primaryDark,
                      ), // Aktif olduğu için rengi koyu
                      onPressed: () {},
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
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AddItemScreen(),
                            ),
                          );
                        },
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.person_outline,
                        size: 30,
                        color: AppColors.textMain,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ProfileScreen(),
                          ),
                        );
                      },
                    ),
                    // ...
                  ],
                ),
              ),
            ), */
          ],
        ),
      ),
    );
  }
}
 */

import 'package:flutter/material.dart';
import 'package:kayip_esya_projesi/core/constans/app_colors.dart';
import 'package:kayip_esya_projesi/screens/home/item_detail_screen.dart'; // Kendi dosya yoluna göre düzenle
import 'package:kayip_esya_projesi/screens/home/search/search_screen.dart';
import 'package:kayip_esya_projesi/widgets/lost_item_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Arka plancı arkadaşların veritabanından çekeceği ana liste (Detay sayfası için verileri zenginleştirdik)
  // Map tipini String, dynamic yaptık çünkü resimler bir liste (List<String>) olarak tutulacak
  final List<Map<String, dynamic>> _allItems = [
    {
      'title': 'Anahtar', 
      'location': 'EEF Önü', 
      'date': '19.01.2026',
      'description': 'Üzerinde Galatasaray amblemli anahtarlık olan 3\'lü ev anahtarı.',
      'imageUrls': ['https://via.placeholder.com/600x400.png?text=Anahtar+1', 'https://via.placeholder.com/600x400.png?text=Anahtar+2'],
    },
    {
      'title': 'Cüzdan', 
      'location': 'Yemekhane', 
      'date': '20.02.2026',
      'description': 'Siyah deri cüzdan. İçinde öğrenci kimliği ve bir miktar nakit var.',
      'imageUrls': ['https://via.placeholder.com/600x400.png?text=Cuzdan'],
    },
    {
      'title': 'Kart', 
      'location': 'Kütüphane', 
      'date': '21.02.2026',
      'description': 'Sarı renkli öğrenci yemekhane kartı.',
      'imageUrls': ['https://via.placeholder.com/600x400.png?text=Kart'],
    },
    {
      'title': 'Telefon', 
      'location': 'Kantın', 
      'date': '15.01.2026',
      'description': 'Siyah kılıflı iPhone 13. Ekranının sağ alt köşesinde ufak bir çatlak var.',
      'imageUrls': ['https://via.placeholder.com/600x400.png?text=Telefon+1', 'https://via.placeholder.com/600x400.png?text=Telefon+2'],
    },
    {
      'title': 'Anahtar', 
      'location': 'Spor Salonu', 
      'date': '25.02.2026',
      'description': 'Soyunma odası dolap anahtarı, üzerinde 42 numara yazıyor.',
      'imageUrls': ['https://via.placeholder.com/600x400.png?text=Dolap+Anahtari'],
    },
  ];

  // Ekranda gösterilecek olan filtrelenmiş ve sıralanmış liste
  List<Map<String, dynamic>> _displayedItems = [];

  // Seçili Filtre ve Sıralama Durumları
  String _selectedCategory = 'Hepsi';
  String _selectedSort = 'En Yeni'; 

  @override
  void initState() {
    super.initState();
    _applyFiltersAndSort(); // Ekran açıldığında listeyi hazırla
  }

  // Tarih metnini (GG.AA.YYYY) DateTime objesine çeviren yardımcı fonksiyon
  DateTime _parseDate(String dateStr) {
    final parts = dateStr.split('.');
    if (parts.length == 3) {
      return DateTime(
        int.parse(parts[2]),
        int.parse(parts[1]),
        int.parse(parts[0]),
      );
    }
    return DateTime.now(); 
  }

  // Filtreleme ve Sıralama işlemlerini ana listeye uygulayan fonksiyon
  void _applyFiltersAndSort() {
    setState(() {
      if (_selectedCategory == 'Hepsi') {
        _displayedItems = List.from(_allItems);
      } else {
        _displayedItems = _allItems
            .where((item) => item['title'] == _selectedCategory)
            .toList();
      }

      _displayedItems.sort((a, b) {
        DateTime dateA = _parseDate(a['date']!);
        DateTime dateB = _parseDate(b['date']!);

        if (_selectedSort == 'En Yeni') {
          return dateB.compareTo(dateA); 
        } else {
          return dateA.compareTo(dateB); 
        }
      });
    });
  }

  // Filtreleme Menüsü
  void _showFilterModal() {
    final categories = ['Hepsi', 'Anahtar', 'Cüzdan', 'Kart', 'Telefon', 'Kimlik kartı'];

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Kategori Filtresi', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
              const Divider(),
              ...categories.map((category) {
                return RadioListTile<String>(
                  title: Text(category),
                  value: category,
                  groupValue: _selectedCategory,
                  activeColor: AppColors.primaryDark,
                  onChanged: (value) {
                    _selectedCategory = value!;
                    _applyFiltersAndSort(); 
                    Navigator.pop(context); 
                  },
                );
              }).toList(),
            ],
          ),
        );
      },
    );
  }

  // Sıralama Menüsü
  void _showSortModal() {
    final sortOptions = ['En Yeni', 'En Eski'];

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('İlanları Sırala', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
              const Divider(),
              ...sortOptions.map((option) {
                return RadioListTile<String>(
                  title: Text(option),
                  value: option,
                  groupValue: _selectedSort,
                  activeColor: AppColors.primaryDark,
                  onChanged: (value) {
                    _selectedSort = value!;
                    _applyFiltersAndSort(); 
                    Navigator.pop(context); 
                  },
                );
              }).toList(),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        // Artık Stack'e ihtiyacımız yok çünkü BottomNavigationBar'ı MainScreen'e taşıdık
        child: Column(
          children: [
            const SizedBox(height: 10),
            // Logo Kısmı
            Center(
              child: Column(
                children: [
                  Image.asset('assets/logo.png', height: 145,),
                ],
              ),
            ),
            //const SizedBox(height: 0),

            // Arama Çubuğu
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const SearchScreen()));
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24.0),
                    border: Border.all(color: Colors.grey.shade400),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Search for ...', style: TextStyle(color: Colors.grey.shade600, fontSize: 16)),
                      const Icon(Icons.search, color: AppColors.textMain),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Filtrele ve Sırala Butonları
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton.icon(
                    onPressed: _showFilterModal,
                    icon: const Icon(Icons.filter_alt_outlined, color: AppColors.textMain),
                    label: Text(
                      _selectedCategory == 'Hepsi' ? 'Filtrele' : _selectedCategory,
                      style: const TextStyle(color: AppColors.textMain),
                    ),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      side: BorderSide(
                        color: _selectedCategory == 'Hepsi' ? Colors.grey.shade400 : AppColors.primaryDark,
                        width: _selectedCategory == 'Hepsi' ? 1 : 2,
                      ),
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: _showSortModal,
                    label: Text(_selectedSort, style: const TextStyle(color: AppColors.textMain)),
                    icon: const Icon(Icons.swap_vert, color: AppColors.textMain),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      side: BorderSide(color: Colors.grey.shade400),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Dinamik İlan Listesi
            Expanded(
              child: _displayedItems.isEmpty
                  ? const Center(child: Text('Bu kategoriye ait ilan bulunamadı.', style: TextStyle(color: Colors.grey)))
                  : ListView.builder(
                      padding: const EdgeInsets.only(left: 24.0, right: 24.0, bottom: 100.0), // MainScreen alt barı için boşluk
                      itemCount: _displayedItems.length,
                      itemBuilder: (context, index) {
                        final item = _displayedItems[index];
                        
                        // KİLİT NOKTA: İlan kartını sarmaladık ve tıklandığında detay sayfasına gönderiyoruz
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
                                  // Map içindeki imageUrls'u List<String> olarak dönüştürerek gönderiyoruz
                                  imageUrls: List<String>.from(item['imageUrls']), 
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
      ),
    );
  }
}