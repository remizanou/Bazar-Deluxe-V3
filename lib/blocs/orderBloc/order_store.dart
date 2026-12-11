import 'package:flutter/widgets.dart';

import '../../data/mocks/mockOrders.dart';
import '../../models/orderModel.dart';

/// ─── Commandes globales (état partagé entre les pages) ─────────────────────
/// Store simple basé sur ChangeNotifier : pas de dépendance externe.
/// Contient les achats produits (« BD-… ») et les demandes de service
/// (« RS-… ») affichés dans l'onglet Activité (Mes commandes).
class OrderStore extends ChangeNotifier {
  OrderStore._();

  static final OrderStore instance = OrderStore._();

  List<OrderModel> _orders = MockOrders.initial();

  /// Commandes, de la plus récente à la plus ancienne
  List<OrderModel> get items => List.unmodifiable(_orders);

  bool get isEmpty => _orders.isEmpty;

  /// Nombre de commandes
  int get count => _orders.length;

  /// Commande par référence numérique (« 5334 ») — null si inconnue
  OrderModel? byRefOrNull(String ref) {
    for (final order in _orders) {
      if (order.ref == ref) return order;
    }
    return null;
  }

  /// Commande par référence (première commande si la référence est inconnue)
  OrderModel byRef(String ref) =>
      byRefOrNull(ref) ?? _orders.first;

  /// Ajoute une commande en tête de liste (achat ou demande envoyée)
  void add(OrderModel order) {
    _orders.insert(0, order);
    notifyListeners();
  }

  /// Passe la commande à l'étape suivante du suivi (démonstration)
  void advance(String ref) {
    final order = byRefOrNull(ref);
    if (order == null || order.isCompleted) return;
    order.nextStep();
    notifyListeners();
  }

  void clear() {
    _orders = [];
    notifyListeners();
  }
}

/// Instance unique des commandes.
final OrderStore orderStore = OrderStore.instance;
