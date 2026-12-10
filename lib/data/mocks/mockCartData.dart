import '../../models/cartItemModel.dart';
import 'mockProducts.dart';

/// ─── Données fictives : page Panier ────────────────────────────────────────
class MockCartData {
  MockCartData._();

  /// Contenu initial du panier (modifiez les identifiants pour changer le panier)
  static List<CartItemModel> initialItems() => [
        CartItemModel(product: MockProducts.byId("3"), quantity: 1),
        CartItemModel(product: MockProducts.byId("2"), quantity: 1),
      ];

  /// Livraison offerte à partir de ce montant (FCFA)
  static const int freeShippingThreshold = 50000;
}
