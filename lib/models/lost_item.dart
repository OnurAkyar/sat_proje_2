class LostItem {
  final String id;
  final String title;
  final String location;
  final DateTime date;
  final String description;
  final List<String> imageUrls;
  final bool isApproved;

  LostItem({
    required this.id,
    required this.title,
    required this.location,
    required this.date,
    required this.description,
    required this.imageUrls,
    required this.isApproved,
  });

  factory LostItem.fromMap(Map<String, dynamic> map) {
    return LostItem(
      id: map['id'].toString(),
      title: map['title'] ?? '',
      location: map['location'] ?? '',
      date: map['date'] != null
          ? DateTime.parse(map['date'])
          : DateTime.parse(map['created_at']),
      description: map['description'] ?? '',
      imageUrls: List<String>.from(map['image_urls'] ?? []),
      isApproved: map['is_approved'] ?? false,
    );
  }
}
