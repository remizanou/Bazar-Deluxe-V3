import '../base/Consts/enums.dart';

/// ─── Modèle d'annonce / article du marché ──────────────────────────────────
/// Un article est soit un [ArticleType.produit] (bien à vendre),
/// soit un [ArticleType.service] (prestation à demander) : la fiche détail
/// n'affiche pas les mêmes informations ni les mêmes boutons d'action.
class ProductModel {
  final String id;
  final String name;

  /// Prix en FCFA (tarif indicatif pour un service)
  final int price;

  /// Nom de la catégorie (voir mockCategories)
  final String category;

  /// Fichier dans assets/images/ — null = placeholder dégradé + icône
  final String? image;

  /// Stock restant (affiché en rouge sous 5 unités) — 0 pour un service
  final int stock;

  final String sellerName;
  final double sellerRating;
  final String description;

  /// Produit : délai de livraison — Service : délai de réponse / disponibilité
  final String deliveryDelay;

  /// Ex : "Très bon état" (produits uniquement)
  final String condition;

  /// "Ville, quartier" — la ville sert aux cartes livraison / prestation
  final String location;
  final bool isNew;
  final bool isFavorite;

  /// Type d'article : produit à vendre ou service à demander
  final ArticleType type;

  /// Propriété vérifié : "vendeur vérifié" / "prestataire vérifié"
  final bool verified;

  /// Frais de livraison minimes en FCFA (produits uniquement, ex : 500)
  final int? deliveryFee;

  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    this.image,
    required this.stock,
    required this.sellerName,
    required this.sellerRating,
    required this.description,
    required this.deliveryDelay,
    required this.condition,
    required this.location,
    this.isNew = false,
    this.isFavorite = false,
    this.type = ArticleType.produit,
    this.verified = false,
    this.deliveryFee,
  });

  /// Vrai si l'article est un service (parcours « Demander ce service »)
  bool get isService => type == ArticleType.service;

  /// Rôle affiché sous le nom : vendeur / prestataire
  String get role => isService ? "prestataire" : "vendeur";

  /// Ville extraite de `location` ("Lomé, Bè" → "Lomé")
  String get city {
    final String value = location.trim();
    final int separator = value.indexOf(",");
    return (separator == -1 ? value : value.substring(0, separator)).trim();
  }

  ProductModel copyWith({
    int? stock,
    bool? isFavorite,
    ArticleType? type,
    bool? verified,
    int? deliveryFee,
  }) {
    return ProductModel(
      id: id,
      name: name,
      price: price,
      category: category,
      image: image,
      stock: stock ?? this.stock,
      sellerName: sellerName,
      sellerRating: sellerRating,
      description: description,
      deliveryDelay: deliveryDelay,
      condition: condition,
      location: location,
      isNew: isNew,
      isFavorite: isFavorite ?? this.isFavorite,
      type: type ?? this.type,
      verified: verified ?? this.verified,
      deliveryFee: deliveryFee ?? this.deliveryFee,
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "price": price,
        "category": category,
        "image": image,
        "stock": stock,
        "sellerName": sellerName,
        "sellerRating": sellerRating,
        "description": description,
        "deliveryDelay": deliveryDelay,
        "condition": condition,
        "location": location,
        "isNew": isNew,
        "isFavorite": isFavorite,
        "type": type.name,
        "verified": verified,
        "deliveryFee": deliveryFee,
      };

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["id"].toString(),
      name: json["name"].toString(),
      price: json["price"] ?? 0,
      category: json["category"].toString(),
      image: json["image"],
      stock: json["stock"] ?? 0,
      sellerName: json["sellerName"]?.toString() ?? "",
      sellerRating: (json["sellerRating"] ?? 0).toDouble(),
      description: json["description"]?.toString() ?? "",
      deliveryDelay: json["deliveryDelay"]?.toString() ?? "",
      condition: json["condition"]?.toString() ?? "",
      location: json["location"]?.toString() ?? "",
      isNew: json["isNew"] ?? false,
      isFavorite: json["isFavorite"] ?? false,
      type: ArticleType.fromName(json["type"]?.toString()),
      verified: json["verified"] ?? false,
      deliveryFee: json["deliveryFee"],
    );
  }
}
