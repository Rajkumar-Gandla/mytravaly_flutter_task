// lib/Models/hotel_model.dart
class Hotel {
  final String id;
  final String name;
  final String city;
  final String state;
  final String country;
  final String? imageUrl;

  Hotel({
    required this.id,
    required this.name,
    required this.city,
    required this.state,
    required this.country,
    this.imageUrl,
  });

  factory Hotel.fromJson(Map<String, dynamic> json) {
    return Hotel(
      id: (json['id'] ?? json['hotel_id'] ?? '').toString(),
      name: (json['hotel_name'] ?? json['name'] ?? 'Unknown') as String,
      city: (json['city'] ?? '') as String,
      state: (json['state'] ?? '') as String,
      country: (json['country'] ?? '') as String,
      imageUrl: json['image'] != null ? json['image'] as String : null,
    );
  }
}
