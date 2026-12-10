import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/pages/PublishPage/PublishPreviewPageMixin.dart';
import 'package:flutter/widgets.dart';

/// ─── Page Prévisualisation (troisième étape du parcours Publier) ───────────
/// Reçoit les données du formulaire via les arguments de la route.
class PublishPreviewPage extends StatefulWidget {
  const PublishPreviewPage({super.key});

  static const String id = Routes.publishPreview;

  @override
  State<PublishPreviewPage> createState() => _PublishPreviewPageState();
}

class _PublishPreviewPageState extends State<PublishPreviewPage>
    with PublishPreviewPageMixin<PublishPreviewPage> {
  @override
  Widget build(BuildContext context) {
    return buildPage(context);
  }
}
