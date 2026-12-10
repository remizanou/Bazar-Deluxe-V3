import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/pages/PublishPage/PublishPageMixin.dart';
import 'package:bazar_deluxe_v3/widgets/Pages/pageReturnWidgets.dart';
import 'package:flutter/widgets.dart';

/// ─── Page Publier (page avec retour) ───────────────────────────────────────
/// Annonce en 3 étapes : Infos → Prix → Publication.
class PublishPage extends StatefulWidget {
  const PublishPage({super.key});

  static const String id = Routes.publish;

  @override
  State<PublishPage> createState() => _PublishPageState();
}

class _PublishPageState extends State<PublishPage> with PublishPageMixin<PublishPage> {
  @override
  void dispose() {
    disposeControllers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageReturnWidget(
      title: publishTitle,
      paddingHorizontal: 16,
      body: buildBody(context),
    );
  }
}
