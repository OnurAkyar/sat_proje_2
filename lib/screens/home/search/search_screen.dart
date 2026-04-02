import 'package:flutter/material.dart';
import 'package:kayip_esya_projesi/core/constans/app_colors.dart';
import 'search_results_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  // Boşken gösterilecek varsayılan öneriler
  final List<String> _defaultSuggestions = ['Anahtar', 'Cüzdan', 'Kütüphane', 'Yemekhane', 'Kart'];

  // İleride Supabase'den gelecek liste
  final List<Map<String, String>> _allMockItems = [
    {'title': 'Anahtar', 'location': 'EEF Önü', 'date': '19.01.2026'},
    {'title': 'Cüzdan', 'location': 'Yemekhane', 'date': '20.02.2026'},
    {'title': 'Anahtar', 'location': 'Kütüphane', 'date': '22.02.2026'}, 
    {'title': 'Kart', 'location': 'Kütüphane', 'date': '21.02.2026'},
  ];

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
    });
  }

  void _goToSearchResults(String query) {
    if (query.trim().isEmpty) return;
    
    // push yerine pushReplacement kullanıyoruz!
    // Böylece Arama ekranı hafızadan silinip yerine Sonuç ekranı geliyor.
    Navigator.pushReplacement( 
      context,
      MaterialPageRoute(
        builder: (context) => SearchResultsScreen(searchQuery: query),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // YAPAY ZEKA DEĞİL, AKILLI FİLTRELEME: 
    // Yazılan metne göre eşleşen ilan başlıklarını ve mekanlarını tekrarsız olarak (Set kullanarak) buluyoruz.
    Set<String> activeSuggestions = {};
    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      for (var item in _allMockItems) {
        // Eğer eşyanın adında geçiyorsa önerilere ekle
        if (item['title']!.toLowerCase().contains(query)) {
          activeSuggestions.add(item['title']!);
        }
        // Eğer mekanda geçiyorsa önerilere ekle
        if (item['location']!.toLowerCase().contains(query)) {
          activeSuggestions.add(item['location']!);
        }
      }
    }
    
    // Set'i ekranda göstermek için tekrar List'e çeviriyoruz
    final suggestionList = activeSuggestions.toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Arama Çubuğu Kısmı (Aynı kalıyor)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: AppColors.primaryDark),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      autofocus: true,
                      onChanged: _onSearchChanged,
                      onSubmitted: _goToSearchResults, 
                      decoration: InputDecoration(
                        hintText: 'Mekan veya eşya arayın...',
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.search, color: AppColors.primaryDark),
                          onPressed: () => _goToSearchResults(_searchController.text),
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24.0),
                          borderSide: const BorderSide(color: AppColors.primaryDark),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24.0),
                          borderSide: const BorderSide(color: AppColors.primaryDark, width: 2),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Alt Kısım: Arama yoksa Çipler, Arama varsa Metin Listesi
            Expanded(
              child: _searchQuery.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 10),
                          const Text(
                            'Öneriler',
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primaryDark),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8.0,
                            runSpacing: 8.0,
                            children: _defaultSuggestions.map((suggestion) {
                              return ActionChip(
                                label: Text(suggestion),
                                backgroundColor: AppColors.textFieldFill,
                                side: BorderSide.none,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                onPressed: () => _goToSearchResults(suggestion),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: suggestionList.length,
                      itemBuilder: (context, index) {
                        final suggestionText = suggestionList[index];
                        return ListTile(
                          leading: const Icon(Icons.search, color: Colors.grey), // Sol tarafa küçük bir büyüteç
                          title: Text(
                            suggestionText,
                            style: const TextStyle(fontSize: 16, color: AppColors.textMain),
                          ),
                          // Yanına küçük bir ok koyarak tıklanabilir hissi veriyoruz
                          trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                          onTap: () {
                            // Listedeki metne tıklayınca Sonuç ekranına atar
                            _goToSearchResults(suggestionText);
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