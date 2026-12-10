import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/pages/ProductDetailPage/ProductDetailPageMixin.dart';
import 'package:bazar_deluxe_v3/widgets/Pages/pageReturnWidgets.dart';
import 'package:flutter/widgets.dart';

/// ─── Page Fiche produit (page avec retour) ─────────────────────────────────
/// Photo, prix, stock restant, vendeur, livraison estimée, quantité,
/// bouton Retour. Identifiant produit passé par `arguments` de la route.
class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({super.key});

  static const String id = Routes.productDetail;

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage>
    with ProductDetailPageMixin<ProductDetailPage> {
  @override
  Widget build(BuildContext context) {
    return PageReturnWidget(
      title: detailTitle,
      paddingHorizontal: 16,
      trailing: buildFavoriteButton(context),
      body: buildBody(context),
    );
  }
}
