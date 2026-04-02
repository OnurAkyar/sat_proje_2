import 'package:flutter/material.dart';
import 'package:kayip_esya_projesi/core/constans/app_colors.dart';
import 'package:kayip_esya_projesi/screens/home/item_detail_screen.dart'; // Eklenen import
import 'package:kayip_esya_projesi/screens/home/search/search_screen.dart';
import 'package:kayip_esya_projesi/widgets/lost_item_card.dart';

class SearchResultsScreen extends StatefulWidget {
  final String searchQuery;

  const SearchResultsScreen({Key? key, required this.searchQuery}) : super(key: key);

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  // Veri tipini dynamic yaptık ve detay bilgilerini ekledik
  final List<Map<String, dynamic>> _allItems = [
    {
      'title': 'Anahtar', 'location': 'EEF Önü', 'date': '19.01.2026',
      'description': 'Üzerinde Galatasaray amblemli anahtarlık olan 3\'lü ev anahtarı.',
      'imageUrls': ['https://via.placeholder.com/600x400.png?text=Anahtar+1'],
    },
    {
      'title': 'Cüzdan', 'location': 'Yemekhane', 'date': '20.02.2026',
      'description': 'Siyah deri cüzdan. İçinde öğrenci kimliği var.',
      'imageUrls': ['https://via.placeholder.com/600x400.png?text=Cuzdan'],
    },
    {
      'title': 'Kart', 'location': 'Kütüphane', 'date': '21.02.2026',
      'description': 'Sarı renkli öğrenci yemekhane kartı.',
      'imageUrls': ['https://via.placeholder.com/600x400.png?text=Kart'],
    },
    {
      'title': 'Telefon', 'location': 'Kantın', 'date': '15.01.2026',
      'description': 'Siyah kılıflı iPhone 13.',
      'imageUrls': ['https://via.placeholder.com/600x400.png?text=Telefon'],
    },
    {
      'title': 'Anahtar', 'location': 'Spor Salonu', 'date': '25.02.2026',
      'description': 'Soyunma odası dolap anahtarı.',
      'imageUrls': ['https://via.placeholder.com/600x400.png?text=Dolap+Anahtari'],
    },
  ];

  List<Map<String, dynamic>> _displayedItems = [];
  String _selectedCategory = 'Hepsi';
  String _selectedSort = 'En Yeni';

  @override
  void initState() {
    super.initState();
    _processItems();
  }

  DateTime _parseDate(String dateStr) {
    final parts = dateStr.split('.');
    if (parts.length == 3) {
      return DateTime(int.parse(parts[2]), int.parse(parts[1]), int.parse(parts[0]));
    }
    return DateTime.now();
  }

  void _processItems() {
    setState(() {
      var tempItems = _allItems.where((item) {
        final query = widget.searchQuery.toLowerCase();
        final titleMatch = item['title']!.toLowerCase().contains(query);
        final locationMatch = item['location']!.toLowerCase().contains(query);
        return titleMatch || locationMatch;
      }).toList();

      if (_selectedCategory != 'Hepsi') {
        tempItems = tempItems.where((item) => item['title'] == _selectedCategory).toList();
      }

      tempItems.sort((a, b) {
        DateTime dateA = _parseDate(a['date']!);
        DateTime dateB = _parseDate(b['date']!);
        return _selectedSort == 'En Yeni' ? dateB.compareTo(dateA) : dateA.compareTo(dateB);
      });

      _displayedItems = tempItems;
    });
  }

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
                  title: Text(category), value: category, groupValue: _selectedCategory, activeColor: AppColors.primaryDark,
                  onChanged: (value) {
                    _selectedCategory = value!;
                    _processItems();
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
                  title: Text(option), value: option, groupValue: _selectedSort, activeColor: AppColors.primaryDark,
                  onChanged: (value) {
                    _selectedSort = value!;
                    _processItems();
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
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Center(
              child: Column(
                children: [
                  Icon(Icons.inventory_2_outlined, size: 40, color: AppColors.textMain),
                  Text('LOST N FOUND', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  // 1. GERİ BUTONU (Bir önceki sayfaya / arama sonucuna döner)
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: AppColors.primaryDark),
                    onPressed: () {
                      // Eğer arkada dönebileceği bir sayfa varsa (ki her zaman var), bir katman geriye git
                      if (Navigator.canPop(context)) {
                        Navigator.pop(context);
                      }
                    },
                  ),
                  
                  // 2. ARAMA ÇUBUĞU (Arama ekranını bu sayfanın üstüne açar)
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        // Yanlışlıkla basılırsa diye Arama ekranını sonuçların ÜSTÜNE açıyoruz.
                        // Böylece SearchScreen'de geri tuşuna basarsa direkt bu sonuç ekranına dönecek!
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const SearchScreen()),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                        decoration: BoxDecoration(
                          color: AppColors.textFieldFill,
                          borderRadius: BorderRadius.circular(24.0),
                          border: Border.all(color: AppColors.primaryDark, width: 1.5),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${widget.searchQuery} (${_displayedItems.length} ilan)', 
                              style: const TextStyle(color: AppColors.primaryDark, fontSize: 16, fontWeight: FontWeight.bold)
                            ),
                            const Icon(Icons.search, color: AppColors.primaryDark),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
              ),
            ),
            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton.icon(
                    onPressed: _showFilterModal,
                    icon: const Icon(Icons.filter_alt_outlined, color: AppColors.textMain),
                    label: Text(_selectedCategory == 'Hepsi' ? 'Filtrele' : _selectedCategory, style: const TextStyle(color: AppColors.textMain)),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      side: BorderSide(color: _selectedCategory == 'Hepsi' ? Colors.grey.shade400 : AppColors.primaryDark, width: _selectedCategory == 'Hepsi' ? 1 : 2),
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

            Expanded(
              child: _displayedItems.isEmpty
                  ? const Center(child: Text('Bu kriterlere uygun ilan bulunamadı.', style: TextStyle(color: Colors.grey, fontSize: 16)))
                  : ListView.builder(
                      padding: const EdgeInsets.only(left: 24.0, right: 24.0, bottom: 20.0), // Alt barı kaldırdığımız için boşluğu azalttık
                      itemCount: _displayedItems.length,
                      itemBuilder: (context, index) {
                        final item = _displayedItems[index];
                        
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