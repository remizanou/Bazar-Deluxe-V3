import 'package:flutter/widgets.dart';

import '../../data/mocks/mockCartData.dart';
import '../../models/cartItemModel.dart';
import '../../models/productModel.dart';

/// ─── Panier global (état partagé entre les pages) ──────────────────────────
/// Store simple basé sur ChangeNotifier : pas de dépendance externe.
/// Le contenu de départ provient des données fictives (mockCartData).
class CartStore extends ChangeNotifier {
  CartStore._();

  static final CartStore instance = CartStore._();

  List<CartItemModel> _items = MockCartData.initialItems();

  List<CartItemModel> get items => List.unmodifiable(_items);

  bool get isEmpty => _items.isEmpty;

  /// Nombre total d'articles (badge du BottomNavBar)
  int get count => _items.fold(0, (sum, item) => sum + item.quantity);

  /// Sous-total en FCFA
  int get subtotal => _items.fold(0, (sum, item) => sum + item.subtotal);

  /// Ajoute un produit (ou incrémente la quantité s'il est déjà présent)
  void add(ProductModel product, {int quantity = 1}) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index == -1) {
      _items.add(CartItemModel(product: product, quantity: quantity));
    } else {
      _items[index] = _items[index].quantity + quantity >= 1
          ? _items[index].copyWith(quantity: _items[index].quantity + quantity)
          : _items[index];
    }
    notifyListeners();
  }

  /// Change la quantité d'une ligne (retire la ligne si la quantité tombe à 0)
  void setQuantity(String productId, int quantity) {
    final index = _items.indexWhere((item) => item.product.id == productId);
    if (index == -1) return;
    if (quantity <= 0) {
      _items.removeAt(index);
    } else {
      _items[index] = _items[index].copyWith(quantity: quantity);
    }
    notifyListeners();
  }

  /// Incrémente / décrémente la quantité
  void increment(String productId) {
    final index = _items.indexWhere((item) => item.product.id == productId);
    if (index == -1) return;
    _items[index] = _items[index].copyWith(quantity: _items[index].quantity + 1);
    notifyListeners();
  }

  void decrement(String productId) {
    final index = _items.indexWhere((item) => item.product.id == productId);
    if (index == -1) return;
    final newQuantity = _items[index].quantity - 1;
    if (newQuantity <= 0) {
      _items.removeAt(index);
    } else {
      _items[index] = _items[index].copyWith(quantity: newQuantity);
    }
    notifyListeners();
  }

  /// Retire une ligne
  void remove(String productId) {
    _items.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  void clear() {
    _items = [];
    notifyListeners();
  }
}

/// Instance unique du panier.
final CartStore cartStore = CartStore.instance;
