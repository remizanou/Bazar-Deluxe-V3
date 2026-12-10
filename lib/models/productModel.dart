/// Modèle d'annonce / produit du marché.
class ProductModel {
  final String id;
  final String name;

  /// Prix en FCFA
  final int price;

  /// Nom de la catégorie (voir mockCategories)
  final String category;

  /// Fichier dans assets/images/ — null = placeholder dégradé + icône
  final String? image;

  /// Stock restant (affiché en rouge sous 5 unités)
  final int stock;

  final String sellerName;
  final double sellerRating;
  final String description;

  /// Ex : "2 à 4 jours"
  final String deliveryDelay;

  /// Ex : "Très bon état"
  final String condition;
  final String location;
  final bool isNew;
  final bool isFavorite;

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
  });

  ProductModel copyWith({int? stock, bool? isFavorite}) {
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
    );
  }
}
