import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Themes/themeConst.dart';
import 'package:bazar_deluxe_v3/base/router/appRoute.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appName,
      debugShowCheckedModeBanner: false,

      /// Mode sombre automatique selon le réglage du téléphone
      theme: TAppTheme.lightTheme,
      darkTheme: TAppTheme.darkTheme,
      themeMode: ThemeMode.system,

      /// Localisation française (sélecteur de date, libellés Material...)
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale("fr"), Locale("en")],
      locale: const Locale("fr"),
      initialRoute: Routes.home,
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
