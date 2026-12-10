import 'package:bazar_deluxe_v3/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Test de fumée : vérifie que l'application démarre et que la navigation
/// entre les onglets du BottomNavBar et vers les pages avec retour fonctionne.
void main() {
  testWidgets('navigation entre les onglets du BottomNavBar', (tester) async {
    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();

    /// Accueil
    expect(find.text('Bazar Deluxe'), findsOneWidget);
    expect(find.text('Vendez en 3 étapes'), findsOneWidget);

    /// Recherche (onglet 1)
    await tester.tap(find.text('Recherche'));
    await tester.pumpAndSettle();
    expect(find.text('Recherches récentes'), findsOneWidget);

    /// Panier (onglet 2)
    await tester.tap(find.text('Panier'));
    await tester.pumpAndSettle();
    expect(find.text('Mon panier'), findsOneWidget);
    expect(find.text('Passer la commande'), findsOneWidget);

    /// Compte (onglet 3)
    await tester.tap(find.text('Compte'));
    await tester.pumpAndSettle();
    expect(find.text('Mon compte'), findsOneWidget);
    expect(find.text('Koffi Amégan'), findsOneWidget);

    /// Retour à l'accueil (onglet 0)
    await tester.tap(find.text('Accueil'));
    await tester.pumpAndSettle();
    expect(find.text('Vendez en 3 étapes'), findsOneWidget);
  });

  testWidgets('ouverture de la fiche produit et retour', (tester) async {
    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();

    /// Ouvre la première fiche produit
    await tester.tap(find.text('Sac en cuir artisanal').first);
    await tester.pumpAndSettle();

    expect(find.text('Détail'), findsOneWidget);
    expect(find.text('Ajouter au panier'), findsOneWidget);
    expect(find.text('Acheter'), findsOneWidget);

    /// Retour vers l'accueil
    await tester.tap(find.text('Retour'));
    await tester.pumpAndSettle();
    expect(find.text('Vendez en 3 étapes'), findsOneWidget);
  });

  testWidgets('publication d\'une annonce en 3 étapes', (tester) async {
    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();

    /// Bouton central « Publier »
    await tester.tap(find.text('Publier').last);
    await tester.pumpAndSettle();

    expect(find.text('Publier une annonce'), findsOneWidget);
    expect(find.text('1. Infos'), findsOneWidget);

    /// Étape 1 : titre obligatoire
    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    expect(find.text('Ce champ est obligatoire'), findsOneWidget);

    /// Renseigne le titre puis enchaîne
    await tester.enterText(find.byType(TextField).first, 'Test annonce');
    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    expect(find.text('2. Prix'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, '10000');
    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    expect(find.text('3. Publication'), findsOneWidget);

    /// Publie puis revient sur l'accueil
    await tester.tap(find.text('Publier l\'annonce'));
    await tester.pumpAndSettle();
    expect(find.text('Votre annonce a bien été publiée !'), findsOneWidget);
    expect(find.text('Vendez en 3 étapes'), findsOneWidget);
  });
}
