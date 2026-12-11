import '../../base/Consts/enums.dart';
import '../../models/productModel.dart';

/// ─── Données fictives : catalogue (produits + services) ────────────────────
/// Utilisé par l'accueil, la recherche et les fiches détail.
///
/// `image` = nom du fichier dans assets/images/ (ex : "sac_cuir.png").
/// Laissez `null` pour afficher le placeholder dégradé + icône catégorie.
/// Les articles avec `type: ArticleType.service` suivent le parcours
/// « Demander ce service » (pas de panier, pas de stock).
class MockProducts {
  MockProducts._();

  static const List<ProductModel> list = [
    // ─── Produits ───────────────────────────────────────────────────────────
    ProductModel(
      id: "1",
      name: "Sac en cuir artisanal",
      price: 9000,
      category: "Mode",
      image: null,
      stock: 5,
      sellerName: "@businessstore",
      sellerRating: 4.8,
      description:
          "Sac en cuir véritable tenu à la main, doublure intérieure, poche zippée. Très bon état, utilisé quelques fois seulement.",
      deliveryDelay: "2 à 4 jours",
      condition: "Très bon état",
      location: "Lomé, Bè",
      isNew: true,
      verified: true,
      deliveryFee: 500,
    ),
    ProductModel(
      id: "2",
      name: "Chaussures F60 légers",
      price: 12000,
      category: "Mode",
      image: null,
      stock: 8,
      sellerName: "@sneakerhub",
      sellerRating: 4.6,
      description:
          "Paire de sneakers légères, semelle amortissante, taille 42. Portées deux fois, sans défaut.",
      deliveryDelay: "2 à 4 jours",
      condition: "Comme neuf",
      location: "Lomé, Tokoin",
      isNew: true,
      verified: true,
      deliveryFee: 500,
    ),
    ProductModel(
      id: "3",
      name: "Chargeur rapide LDNIO 30W",
      price: 8500,
      category: "Électronique",
      image: null,
      stock: 3,
      sellerName: "@businessstore",
      sellerRating: 4.8,
      description:
          "Double port USB-C et USB-A, charge rapide 30W, garantie 6 mois. Câble non inclus.",
      deliveryDelay: "1 à 3 jours",
      condition: "Neuf",
      location: "Lomé, Grand Marché",
      verified: true,
      deliveryFee: 500,
    ),
    ProductModel(
      id: "4",
      name: "Chaussures de sécurité",
      price: 35000,
      category: "Mode",
      image: null,
      stock: 4,
      sellerName: "@proSafety",
      sellerRating: 4.5,
      description:
          "Bottes de sécurité cuir, embout acier, semelle anti-perforation, pointures 40 à 45.",
      deliveryDelay: "3 à 5 jours",
      condition: "Neuf",
      location: "Lomé, Agoè",
      verified: true,
      deliveryFee: 1000,
    ),
    ProductModel(
      id: "5",
      name: "Montre connectée Fit X",
      price: 25000,
      category: "Électronique",
      image: null,
      stock: 6,
      sellerName: "@techplus",
      sellerRating: 4.7,
      description:
          "Écran AMOLED, suivi d'activité, cardiomètre, autonomie 7 jours, étanche IP68.",
      deliveryDelay: "1 à 3 jours",
      condition: "Neuf",
      location: "Lomé, Adidogomé",
      isNew: true,
      verified: true,
      deliveryFee: 500,
    ),
    ProductModel(
      id: "6",
      name: "Casque audio sans fil",
      price: 18500,
      category: "Électronique",
      image: null,
      stock: 12,
      sellerName: "@techplus",
      sellerRating: 4.7,
      description:
          "Réduction de bruit active, 30 h d'autonomie, Bluetooth 5.3, charge rapide USB-C.",
      deliveryDelay: "1 à 3 jours",
      condition: "Neuf",
      location: "Lomé, Adidogomé",
      verified: true,
      deliveryFee: 500,
    ),
    ProductModel(
      id: "7",
      name: "T-shirt coton bio",
      price: 5500,
      category: "Mode",
      image: null,
      stock: 20,
      sellerName: "@cotonstudio",
      sellerRating: 4.4,
      description: "100% coton biologique, coupe droite, tailles S à XL, lavable en machine.",
      deliveryDelay: "2 à 4 jours",
      condition: "Neuf",
      location: "Lomé, Nyékonakpoè",
      verified: true,
      deliveryFee: 500,
    ),
    ProductModel(
      id: "8",
      name: "Lampe de bureau LED",
      price: 14000,
      category: "Maison",
      image: null,
      stock: 7,
      sellerName: "@maisonplus",
      sellerRating: 4.3,
      description:
          "Lampe LED pliable, 3 intensités, chargeable en USB-C, autonomie 12 h.",
      deliveryDelay: "2 à 4 jours",
      condition: "Neuf",
      location: "Lomé, Hédzranawoè",
      verified: true,
      deliveryFee: 500,
    ),
    ProductModel(
      id: "9",
      name: "Machine à café expresso",
      price: 45000,
      category: "Maison",
      image: null,
      stock: 2,
      sellerName: "@maisonplus",
      sellerRating: 4.3,
      description: "15 bar de pression, réservoir 1,2 L, broyeur intégré, pince à café offerte.",
      deliveryDelay: "3 à 5 jours",
      condition: "Très bon état",
      location: "Lomé, Hédzranawoè",
      verified: true,
      deliveryFee: 500,
    ),
    ProductModel(
      id: "10",
      name: "Sérum vitamine C",
      price: 7500,
      category: "Beauté",
      image: null,
      stock: 15,
      sellerName: "@beautylab",
      sellerRating: 4.9,
      description: "Flacon 30 ml, éclat et taches, texture non grasse, utilisation matin et soir.",
      deliveryDelay: "1 à 3 jours",
      condition: "Neuf",
      location: "Lomé, Bè",
      verified: true,
      deliveryFee: 500,
    ),
    ProductModel(
      id: "11",
      name: "Sac à dos urbain",
      price: 15000,
      category: "Mode",
      image: null,
      stock: 9,
      sellerName: "@sneakerhub",
      sellerRating: 4.6,
      description: "Sac à dos imperméable, compartiment ordinateur 15 pouces, pochette antivol.",
      deliveryDelay: "2 à 4 jours",
      condition: "Neuf",
      location: "Lomé, Tokoin",
      verified: true,
      deliveryFee: 500,
    ),
    ProductModel(
      id: "12",
      name: "Haltères réglables 20 kg",
      price: 22000,
      category: "Sport",
      image: null,
      stock: 5,
      sellerName: "@fitstore",
      sellerRating: 4.2,
      description: "Paire d'haltères réglables, disques fonte, barre chromée, gaines anti-glisse.",
      deliveryDelay: "3 à 5 jours",
      condition: "Très bon état",
      location: "Lomé, Agoè",
      verified: true,
      deliveryFee: 1000,
    ),

    // ─── Services (parcours « Demander ce service ») ────────────────────────
    ProductModel(
      id: "13",
      name: "Réparation téléphones et électroménager",
      price: 5000,
      category: "Réparation",
      image: null,
      stock: 0,
      sellerName: "@tegservice",
      sellerRating: 4.7,
      description:
          "Réparation de téléphones, ventilateurs et appareils ménagers. Pièces d'origine et intervention rapide.",
      deliveryDelay: "Réponse sous 24 h",
      condition: "Prestation",
      location: "Lomé, Tokoin",
      type: ArticleType.service,
      verified: true,
    ),
    ProductModel(
      id: "14",
      name: "Formation informatique & bureautique",
      price: 15000,
      category: "Formation",
      image: null,
      stock: 0,
      sellerName: "@formapro",
      sellerRating: 4.6,
      description:
          "Cours particuliers ou en groupe : Word, Excel, PowerPoint et initiation à l'internet. Matériel fourni, attestation en fin de parcours.",
      deliveryDelay: "Créneaux du lundi au samedi",
      condition: "Prestation",
      location: "Lomé, Adidogomé",
      type: ArticleType.service,
      isNew: true,
      verified: true,
    ),
    ProductModel(
      id: "15",
      name: "Coiffure à domicile — tresses & défrisage",
      price: 7500,
      category: "Beauté",
      image: null,
      stock: 0,
      sellerName: "@hairbystylo",
      sellerRating: 4.8,
      description:
          "Tresses, défrisage et soin capillaire à domicile. Produits fournis sur demande, intervention le jour même.",
      deliveryDelay: "Intervention le jour même",
      condition: "Prestation",
      location: "Lomé, Bè",
      type: ArticleType.service,
      verified: true,
    ),
  ];

  /// Article par identifiant
  static ProductModel byId(String id) {
    return list.firstWhere((product) => product.id == id, orElse: () => list.first);
  }

  /// Recherche directe (titre + catégorie), utilisée par la page Recherche
  static List<ProductModel> search(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return list;
    return list
        .where((product) =>
            product.name.toLowerCase().contains(q) ||
            product.category.toLowerCase().contains(q) ||
            product.sellerName.toLowerCase().contains(q))
        .toList();
  }

  /// Filtre par catégorie ("Tout" renvoie tout le catalogue)
  static List<ProductModel> byCategory(String category) {
    if (category.toLowerCase() == "tout") return list;
    return list.where((product) => product.category.toLowerCase() == category.toLowerCase()).toList();
  }

  /// Les nouveautés
  static List<ProductModel> get newOnes => list.where((product) => product.isNew).toList();

  /// Les seuls services du catalogue
  static List<ProductModel> get services =>
      list.where((product) => product.isService).toList();
}
