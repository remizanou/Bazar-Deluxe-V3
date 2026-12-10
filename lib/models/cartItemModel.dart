import 'productModel.dart';

/// Ligne du panier.
class CartItemModel {
  final ProductModel product;
  final int quantity;

  const CartItemModel({required this.product, this.quantity = 1});

  int get subtotal => product.price * quantity;

  CartItemModel copyWith({int? quantity}) {
    return CartItemModel(product: product, quantity: quantity ?? this.quantity);
  }

  Map<String, dynamic> toJson() => {"product": product.toJson(), "quantity": quantity};

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      product: ProductModel.fromJson(json["product"]),
      quantity: json["quantity"] ?? 1,
    );
  }
}
