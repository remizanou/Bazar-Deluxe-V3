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

    expect(find.text('Publier'), findsOneWidget);
    expect(find.text('1 · Type'), findsOneWidget);
    expect(find.text('Que souhaitez-vous publier ?'), findsOneWidget);

    /// Étape 1 : un tap sur le type numérique ouvre directement les détails
    await tester.tap(find.text('Produit numérique'));
    await tester.pumpAndSettle();
    expect(find.text('2 · Détails'), findsOneWidget);
    expect(find.text('Titre du contenu'), findsOneWidget);
    expect(find.text('Suivant'), findsNothing);

    /// Étape 2 : catégorie puis champs du produit numérique
    await tester.tap(find.text('Formation'));
    await tester.pumpAndSettle();

    Future<void> fillField(String key, String value) async {
      final finder = find.byKey(ValueKey(key), skipOffstage: false);
      await tester.ensureVisible(finder);
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(ValueKey(key)), value);
      await tester.pumpAndSettle();
    }

    await fillField('publishTitleField', 'Test annonce');
    await fillField('publishPriceField', '8500');
    await fillField('publishDescriptionField', 'Une description complète');

    await tester.tap(find.text('Continuer vers l’aperçu'));
    await tester.pumpAndSettle();

    /// Étape 3 : prévisualisation de l'annonce
    expect(find.text('Prévisualisation'), findsOneWidget);
    expect(find.text('Résumé'), findsOneWidget);
    expect(find.text('Test annonce'), findsOneWidget);
    expect(find.text('Formation'), findsOneWidget);

    /// Confirmation de publication → écran de succès
    await tester.tap(find.text('Publier l’annonce'));
    await tester.pumpAndSettle();
    expect(find.text('Publier votre annonce ?'), findsOneWidget);

    await tester.tap(find.text('Confirmer'));
    await tester.pumpAndSettle();
    expect(find.text('Annonce publiée !'), findsOneWidget);

    /// « Voir mon annonce » ouvre la fiche provisoire puis revient
    await tester.tap(find.text('Voir mon annonce'));
    await tester.pumpAndSettle();
    expect(find.text('Mon annonce'), findsOneWidget);
    expect(find.text('Détails de votre annonce'), findsOneWidget);

    await tester.tap(find.text('Retour'));
    await tester.pumpAndSettle();
    expect(find.text('Annonce publiée !'), findsOneWidget);

    /// Retour à l'accueil
    await tester.ensureVisible(find.text('Retour à l’accueil'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Retour à l’accueil'));
    await tester.pumpAndSettle();
    expect(find.text('Vendez en 3 étapes'), findsOneWidget);
  });
}
