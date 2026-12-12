/// Profil de l'utilisateur connecté (données fictives).
class UserModel {
  final String id;
  final String name;

  /// Identifiant public commençant par @ (ex. « @moustaine_test »)
  final String username;
  final String email;
  final String phone;

  /// Localisation affichée (ex. « Cadjahoun, Cotonou »)
  final String city;

  /// Adresse du site web (ex. « example.com/ »)
  final String website;

  /// Catégorie / activité principale (ex. « Mode »)
  final String category;

  final double rating;
  final int adsCount;
  final int salesCount;
  final int reviewCount;

  /// Abonnés et comptes suivis (statistiques du profil vendeur)
  final int followersCount;
  final int followingCount;

  const UserModel({
    required this.id,
    required this.name,
    this.username = "",
    this.email = "",
    required this.phone,
    required this.city,
    this.website = "",
    this.category = "",
    required this.rating,
    required this.adsCount,
    required this.salesCount,
    required this.reviewCount,
    this.followersCount = 0,
    this.followingCount = 0,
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
        "username": username,
        "email": email,
        "phone": phone,
        "city": city,
        "website": website,
        "category": category,
        "rating": rating,
        "adsCount": adsCount,
        "salesCount": salesCount,
        "reviewCount": reviewCount,
        "followersCount": followersCount,
        "followingCount": followingCount,
      };

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["id"].toString(),
      name: json["name"]?.toString() ?? "",
      username: json["username"]?.toString() ?? "",
      email: json["email"]?.toString() ?? "",
      phone: json["phone"]?.toString() ?? "",
      city: json["city"]?.toString() ?? "",
      website: json["website"]?.toString() ?? "",
      category: json["category"]?.toString() ?? "",
      rating: (json["rating"] ?? 0).toDouble(),
      adsCount: json["adsCount"] ?? 0,
      salesCount: json["salesCount"] ?? 0,
      reviewCount: json["reviewCount"] ?? 0,
      followersCount: json["followersCount"] ?? 0,
      followingCount: json["followingCount"] ?? 0,
    );
  }
}
