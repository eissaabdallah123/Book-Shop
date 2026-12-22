class BookModel {
  final int id;
  final String title;
  final String author;
  final String category;
  final double price;
  final double rating;
  final int available;
  final int quantity;
  final String publishDate;
  final String? cover;
  final String? description;
  bool isFavorite;

  BookModel({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.price,
    required this.rating,
    required this.available,
    required this.quantity,
    required this.publishDate,
    this.cover,
    this.description,
    this.isFavorite = false,
  });

  // دالة تحول الـ JSON القادم من السيرفر إلى كائن BookModel
  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'No Title',
      author: json['author'] is Map
          ? (json['author']['name'] ?? 'Unknown')
          : (json['author']?.toString() ?? 'Unknown'),
      category: (json['categories'] is List && json['categories'].isNotEmpty)
          ? json['categories'][0]['name']
          : (json['category'] ?? 'General'),
      price: double.tryParse(json['price']?.toString() ?? '0') ?? 0.0,
      rating: double.tryParse(json['rating']?.toString() ?? '0') ?? 0.0,
      available: json['available'] ?? 0,
      quantity: json['quantity'] ?? 0,
      publishDate: json['publish_date'] ?? 'N/A',
      cover: json['cover'],
      description: json['description'],
      isFavorite: json['isFavorite'] ?? false,
    );
  }
}
