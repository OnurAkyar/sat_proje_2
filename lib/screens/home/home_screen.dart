import 'package:flutter/material.dart';
import 'package:kayip_esya_projesi/core/constans/app_colors.dart';
import 'package:kayip_esya_projesi/models/lost_item.dart';
import 'package:kayip_esya_projesi/screens/home/item_detail_screen.dart';
import 'package:kayip_esya_projesi/screens/home/search/search_screen.dart';
import 'package:kayip_esya_projesi/widgets/lost_item_card.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // --- Filtreleme Değişkenleri ---
  String _selectedCategory = 'Hepsi';
  String _selectedSort = 'En Yeni';

  // --- Modal Menüler (Kategori Seçimi) ---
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
        return StatefulBuilder(
          // Modal içindeki seçimlerin anlık görünmesi için
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 20.0,
                horizontal: 16.0,
              ),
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
                  ...categories.map(
                    (category) => RadioListTile<String>(
                      title: Text(category),
                      value: category,
                      groupValue: _selectedCategory,
                      activeColor: AppColors.primaryDark,
                      onChanged: (value) {
                        setState(() => _selectedCategory = value!);
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // --- Modal Menüler (Sıralama Seçimi) ---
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
              ...sortOptions.map(
                (option) => RadioListTile<String>(
                  title: Text(option),
                  value: option,
                  groupValue: _selectedSort,
                  activeColor: AppColors.primaryDark,
                  onChanged: (value) {
                    setState(() => _selectedSort = value!);
                    Navigator.pop(context);
                  },
                ),
              ),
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
            const SizedBox(height: 10),
            Center(child: Image.asset('assets/logo.png', height: 145)),

            // --- Arama Çubuğu ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SearchScreen()),
                ),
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
                        'Arama yap...',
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

            // --- Filtrele ve Sırala Butonları ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton.icon(
                    onPressed: _showFilterModal,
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
                      ),
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: _showSortModal,
                    icon: const Icon(
                      Icons.swap_vert,
                      color: AppColors.textMain,
                    ),
                    label: Text(
                      _selectedSort,
                      style: const TextStyle(color: AppColors.textMain),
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

            // --- İlan Listesi (CANLI AKIŞ) ---
            Expanded(
              child: StreamBuilder<List<Map<String, dynamic>>>(
                stream: Supabase.instance.client
                    .from('items')
                    .stream(primaryKey: ['id'])
                    .eq('is_approved', true),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryDark,
                      ),
                    );
                  }

                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(
                      child: Text(
                        'İlan bulunamadı.',
                        style: TextStyle(color: Colors.grey),
                      ),
                    );
                  }

                  // 1. Veriyi modele çevir
                  List<LostItem> items = snapshot.data!
                      .map((item) => LostItem.fromMap(item))
                      .toList();

                  // 2. Kategori Filtrelemesi Uygula
                  if (_selectedCategory != 'Hepsi') {
                    items = items
                        .where((item) => item.title == _selectedCategory)
                        .toList();
                  }

                  // 3. Sıralama Uygula
                  items.sort((a, b) {
                    if (_selectedSort == 'En Yeni') {
                      return b.date.compareTo(a.date);
                    } else {
                      return a.date.compareTo(b.date);
                    }
                  });

                  if (items.isEmpty) {
                    return const Center(
                      child: Text('Bu kategoride ilan bulunamadı.'),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.only(
                      left: 24.0,
                      right: 24.0,
                      bottom: 100.0,
                    ),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    ItemDetailScreen(item: item),
                              ),
                            );
                          },
                          child: LostItemCard(
                            title: item.title,
                            location: item.location,
                            date:
                                "${item.date.day}.${item.date.month}.${item.date.year}",
                            isApproved: item.isApproved,
                            imageUrl: item.imageUrls.isNotEmpty
                                ? item.imageUrls[0]
                                : null,
                          ),
                        ),
                      );
                    },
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
