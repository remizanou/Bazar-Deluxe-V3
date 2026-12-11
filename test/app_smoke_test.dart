import 'package:bazar_deluxe_v3/base/Functions/FormatAmount.dart';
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

    /// Activité (onglet 2) : liste des commandes et demandes de service
    await tester.tap(find.text('Activité'));
    await tester.pumpAndSettle();
    expect(find.text('Mes commandes'), findsOneWidget);
    expect(find.byIcon(Icons.shopping_bag_rounded), findsOneWidget);
    expect(find.text('Service · N° RS-7904'), findsOneWidget);
    expect(find.text('En attente du prestataire'), findsWidgets);

    /// Ouvre le suivi de la première demande (statut + étapes)
    await tester.tap(find.text('Service · N° RS-7904'));
    await tester.pumpAndSettle();
    expect(find.text('Suivi de la demande'), findsOneWidget);
    expect(find.text('En attente du prestataire'), findsOneWidget);

    final simulateServiceFinder = find.text('Simuler l’étape suivante');
    await tester.scrollUntilVisible(simulateServiceFinder, 300,
        scrollable: find.byType(Scrollable).first);
    await tester.pumpAndSettle();
    await tester.tap(simulateServiceFinder);
    await tester.pumpAndSettle();
    expect(find.text('Confirmée par le prestataire'), findsWidgets);

    /// Retour à la liste des commandes
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Mes commandes'), findsOneWidget);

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

    /// Carte quantité (sous le pli → défilement)
    final quantityFinder = find.text('Quantité');
    await tester.scrollUntilVisible(quantityFinder, 300);
    await tester.pumpAndSettle();
    expect(quantityFinder, findsOneWidget);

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

  testWidgets('parcours demande de service (fiche → formulaire → suivi)',
      (tester) async {
    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();

    /// Ouvre la fiche d'un service depuis la grille de l'accueil
    final serviceFinder = find.text('Réparation téléphones et électroménager');
    await tester.ensureVisible(serviceFinder);
    await tester.pumpAndSettle();
    await tester.tap(serviceFinder);
    await tester.pumpAndSettle();

    /// Fiche service : avis de prestation + bouton unique, pas de panier
    expect(find.text('Détail'), findsOneWidget);
    expect(find.text('Demander ce service'), findsOneWidget);
    expect(find.text('Ajouter au panier'), findsNothing);
    expect(find.text('Quantité'), findsNothing);

    /// Avis de prestation (sous le pli → défilement)
    final noticeFinder = find.text('Prestation à Lomé');
    await tester.scrollUntilVisible(noticeFinder, 300);
    await tester.pumpAndSettle();
    expect(noticeFinder, findsOneWidget);
    expect(find.textContaining('prestataire vérifié'), findsOneWidget);

    /// Ouvre le formulaire « Demander ce service »
    await tester.tap(find.text('Demander ce service'));
    await tester.pumpAndSettle();
    expect(find.text('Demander ce service'), findsOneWidget);
    expect(find.text('Envoyer la demande'), findsOneWidget);
    expect(find.text('Date souhaitée'), findsOneWidget);
    expect(find.text('Créneau'), findsOneWidget);

    /// Date via le sélecteur du système (libellés en français)
    await tester.ensureVisible(find.byKey(const ValueKey('requestDateField')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('requestDateField')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    /// Créneau
    await tester.tap(find.text('Matin'));
    await tester.pumpAndSettle();

    /// Lieu de la prestation (sous le pli → défilement)
    final placeFinder = find.text('Lieu de la prestation');
    await tester.scrollUntilVisible(placeFinder, 300,
        scrollable: find.byType(Scrollable).first);
    await tester.ensureVisible(placeFinder);
    await tester.pumpAndSettle();
    expect(placeFinder, findsOneWidget);
    await tester.tap(find.text('Chez moi'));
    await tester.pumpAndSettle();

    /// Téléphone + description du besoin
    final phoneFinder = find.byKey(const ValueKey('requestPhoneField'));
    await tester.scrollUntilVisible(phoneFinder, 300,
        scrollable: find.byType(Scrollable).first);
    await tester.ensureVisible(phoneFinder);
    await tester.pumpAndSettle();
    await tester.enterText(phoneFinder, '90123456');
    await tester.pumpAndSettle();

    final messageFinder = find.byKey(const ValueKey('requestMessageField'));
    await tester.scrollUntilVisible(messageFinder, 300,
        scrollable: find.byType(Scrollable).first);
    await tester.ensureVisible(messageFinder);
    await tester.pumpAndSettle();
    await tester.enterText(
      messageFinder,
      "Mon écran est cassé, j’ai besoin d’une réparation rapide.",
    );
    await tester.pumpAndSettle();

    /// Envoi → écran de chargement → confirmation
    await tester.tap(find.text('Envoyer la demande'));
    await tester.pump();
    expect(find.text('Envoi de la demande...'), findsOneWidget);
    expect(find.text('Le prestataire est notifié'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();

    expect(find.text('Demande envoyée !'), findsOneWidget);
    expect(find.text('En attente du prestataire'), findsOneWidget);

    /// Suivi de la demande (sous le pli → défilement)
    final simulateFinder = find.text('Simuler l’étape suivante');
    await tester.scrollUntilVisible(simulateFinder, 300);
    await tester.ensureVisible(simulateFinder);
    await tester.pumpAndSettle();
    expect(find.text('Suivi de la demande'), findsOneWidget);

    /// Étape suivante du suivi (démonstration)
    await tester.tap(simulateFinder);
    await tester.pumpAndSettle();
    expect(find.text('Confirmée par le prestataire'), findsWidgets);

    /// Retour à l'accueil
    final homeFinder = find.text('Retour à l’accueil');
    await tester.scrollUntilVisible(homeFinder, 300);
    await tester.ensureVisible(homeFinder);
    await tester.pumpAndSettle();
    await tester.tap(homeFinder);
    await tester.pumpAndSettle();
    expect(find.text('Vendez en 3 étapes'), findsOneWidget);
  });

  testWidgets('parcours d\'achat (fiche → livraison → paiement → suivi)',
      (tester) async {
    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();

    /// Ouvre la fiche d'un produit
    await tester.tap(find.text('Sac en cuir artisanal').first);
    await tester.pumpAndSettle();
    expect(find.text('Acheter'), findsOneWidget);

    /// Étape 1 : livraison
    await tester.tap(find.text('Acheter'));
    await tester.pumpAndSettle();
    expect(find.text('Livraison'), findsOneWidget);
    expect(find.text('Continuer vers le paiement'), findsOneWidget);

    /// Adresse de livraison
    final addressFinder = find.byKey(const ValueKey('checkoutAddressField'));
    await tester.ensureVisible(addressFinder);
    await tester.pumpAndSettle();
    await tester.enterText(addressFinder, 'Tokoin, près du marché');
    await tester.pumpAndSettle();

    /// Téléphone du destinataire
    final deliveryPhoneFinder =
        find.byKey(const ValueKey('checkoutPhoneField'));
    await tester.ensureVisible(deliveryPhoneFinder);
    await tester.pumpAndSettle();
    await tester.enterText(deliveryPhoneFinder, '6879809098');
    await tester.pumpAndSettle();

    /// Modes de livraison (sous le pli → défilement)
    final modeFinder = find.text('Mode de livraison');
    await tester.scrollUntilVisible(modeFinder, 300,
        scrollable: find.byType(Scrollable).first);
    await tester.pumpAndSettle();
    expect(modeFinder, findsOneWidget);
    expect(find.text('À domicile'), findsOneWidget);
    expect(find.text('Point relais'), findsOneWidget);

    /// Mode de livraison : point relais (500 FCFA)
    final relayFinder = find.text('Point relais');
    await tester.ensureVisible(relayFinder);
    await tester.pumpAndSettle();
    await tester.tap(relayFinder);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continuer vers le paiement'));
    await tester.pumpAndSettle();

    /// Étape 2 : paiement
    expect(find.text('Paiement'), findsOneWidget);
    expect(find.text('Mobile Money'), findsOneWidget);
    expect(find.text('T-Money'), findsOneWidget);

    /// Note de prototype (sous le pli → défilement)
    final noteFinder =
        find.text('Prototype : aucun paiement réel n’est effectué.');
    await tester.scrollUntilVisible(noteFinder, 300,
        scrollable: find.byType(Scrollable).first);
    await tester.pumpAndSettle();
    expect(noteFinder, findsOneWidget);

    final numberFinder = find.byKey(const ValueKey('paymentNumberField'));
    await tester.ensureVisible(numberFinder);
    await tester.pumpAndSettle();
    await tester.enterText(numberFinder, '90123456');
    await tester.pumpAndSettle();

    /// Total : 9 000 (article) + 500 (livraison)
    final payFinder = find.text('Payer ${FormatFCFA(9500)} FCFA');
    expect(payFinder, findsOneWidget);
    await tester.ensureVisible(payFinder);
    await tester.pumpAndSettle();
    await tester.tap(payFinder);
    await tester.pump();

    /// Écran de traitement du paiement
    expect(find.text('Traitement du paiement...'), findsOneWidget);
    expect(find.text('Vérification avec l’opérateur…'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();

    /// Étape 3 : confirmation et suivi de la commande
    expect(find.text('Commande confirmée !'), findsOneWidget);
    expect(find.text('Code de confirmation'), findsOneWidget);

    /// Suivi de la commande (sous le pli → défilement)
    final trackingFinder = find.text('Suivi');
    await tester.scrollUntilVisible(trackingFinder, 300,
        scrollable: find.byType(Scrollable).first);
    await tester.pumpAndSettle();
    expect(trackingFinder, findsOneWidget);
    expect(find.text('Paiement confirmé'), findsWidgets);

    /// Étape suivante du suivi (démonstration)
    final simulateFinder = find.text('Simuler l’étape suivante');
    await tester.ensureVisible(simulateFinder);
    await tester.pumpAndSettle();
    await tester.tap(simulateFinder);
    await tester.pumpAndSettle();
    expect(find.text('Livraison à attribuer'), findsWidgets);

    /// Retour à l'accueil
    final homeFinder = find.text('Retour à l’accueil');
    await tester.ensureVisible(homeFinder);
    await tester.pumpAndSettle();
    await tester.tap(homeFinder);
    await tester.pumpAndSettle();
    expect(find.text('Vendez en 3 étapes'), findsOneWidget);
  });
}
