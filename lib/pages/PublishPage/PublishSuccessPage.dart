import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/pages/PublishPage/PublishSuccessPageMixin.dart';
import 'package:flutter/widgets.dart';

/// ─── Page Annonce publiée (confirmation de publication) ────────────────────
class PublishSuccessPage extends StatefulWidget {
  const PublishSuccessPage({super.key});

  static const String id = Routes.publishSuccess;

  @override
  State<PublishSuccessPage> createState() => _PublishSuccessPageState();
}

class _PublishSuccessPageState extends State<PublishSuccessPage>
    with PublishSuccessPageMixin<PublishSuccessPage> {
  @override
  Widget build(BuildContext context) {
    return buildPage(context);
  }
}
