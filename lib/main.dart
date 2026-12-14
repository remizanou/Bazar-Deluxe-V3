import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Themes/themeConst.dart';
import 'package:bazar_deluxe_v3/base/router/appRoute.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  /// ─── Mode Edge-to-Edge ───────────────────────────────────────────────────
  /// Le contenu s'étend jusqu'aux bords de l'écran, y compris derrière la
  /// barre d'état (heure, réseau, Wi-Fi, batterie, notifications).
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  /// ─── Icônes système lisibles ─────────────────────────────────────────────
  /// Le fond de toutes les pages de l'application est clair (couleurs codées
  /// en dur : bgColor, whiteColor…), y compris lorsque le téléphone est réglé
  /// en mode sombre. Les icônes de la barre d'état (heure, réseau, Wi-Fi,
  /// batterie) et de la barre de navigation doivent donc toujours être sombres
  /// pour rester lisibles.
  /// Les pages dotées d'une AppBar recalculent de toute façon leur propre style
  /// selon la couleur réelle de leur barre.
  static const SystemUiOverlayStyle _overlayStyle = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarDividerColor: Colors.transparent,
    systemNavigationBarIconBrightness: Brightness.dark,
    systemNavigationBarContrastEnforced: false,
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appName,
      debugShowCheckedModeBanner: false,

      /// Mode sombre automatique selon le réglage du téléphone
      theme: TAppTheme.lightTheme,
      darkTheme: TAppTheme.darkTheme,
      themeMode: ThemeMode.system,

      /// Icônes système lisibles sur le fond de chaque page : la barre d'état
      /// est transparente et laisse apparaître le fond de l'application.
      /// (Les pages avec AppBar gardent leur propre style, calculé par Flutter.)
      builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: _overlayStyle,
        child: child ?? const SizedBox.shrink(),
      ),

      /// Localisation française (sélecteur de date, libellés Material...)
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale("fr"), Locale("en")],
      locale: const Locale("fr"),
      initialRoute: Routes.home,
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
