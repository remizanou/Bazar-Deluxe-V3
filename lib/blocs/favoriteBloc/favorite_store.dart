import 'package:flutter/widgets.dart';

import '../../models/productModel.dart';

/// ─── Favoris global (état partagé entre les pages) ─────────────────────────
class FavoriteStore extends ChangeNotifier {
  FavoriteStore._();

  static final FavoriteStore instance = FavoriteStore._();

  final Set<String> _ids = {};

  bool contains(ProductModel product) => _ids.contains(product.id);

  bool containsId(String id) => _ids.contains(id);

  int get count => _ids.length;

  /// Ajoute / retire un produit des favoris, retourne le nouvel état
  bool toggle(ProductModel product) {
    if (_ids.contains(product.id)) {
      _ids.remove(product.id);
      notifyListeners();
      return false;
    }
    _ids.add(product.id);
    notifyListeners();
    return true;
  }
}

/// Instance unique des favoris.
final FavoriteStore favoriteStore = FavoriteStore.instance;
