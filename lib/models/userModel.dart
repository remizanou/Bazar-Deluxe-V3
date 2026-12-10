/// Profil de l'utilisateur connecté (données fictives).
class UserModel {
  final String id;
  final String name;
  final String phone;
  final String city;
  final double rating;
  final int adsCount;
  final int salesCount;
  final int reviewCount;

  const UserModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.city,
    required this.rating,
    required this.adsCount,
    required this.salesCount,
    required this.reviewCount,
  });

  /// Initiales pour l'avatar
  String get initials {
    final parts = name.trim().split(RegExp(r"\s+"));
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1)).toUpperCase();
  }

  factory UserModel.emptyUser() => const UserModel(
        id: "",
        name: "",
        phone: "",
        city: "",
        rating: 0,
        adsCount: 0,
        salesCount: 0,
        reviewCount: 0,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "phone": phone,
        "city": city,
        "rating": rating,
        "adsCount": adsCount,
        "salesCount": salesCount,
        "reviewCount": reviewCount,
      };

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["id"].toString(),
      name: json["name"]?.toString() ?? "",
      phone: json["phone"]?.toString() ?? "",
      city: json["city"]?.toString() ?? "",
      rating: (json["rating"] ?? 0).toDouble(),
      adsCount: json["adsCount"] ?? 0,
      salesCount: json["salesCount"] ?? 0,
      reviewCount: json["reviewCount"] ?? 0,
    );
  }
}
