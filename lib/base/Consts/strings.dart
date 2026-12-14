// ─── Chaînes de l'application (français) ───────────────────────────────────

/// Marque
const String appName = "Bazar Deluxe";
const String appSlogan = "Achetez et vendez près de chez vous";

/// Navigation (BottomNavBar)
const String navHome = "Accueil";
const String navSearch = "Recherche";
const String navCart = "Activité";
const String navAccount = "Compte";
const String navPublish = "Publier";

/// Recherche
const String searchHint = "Rechercher un produit, un vendeur...";
const String searchRecentTitle = "Recherches récentes";
const String searchBrowseTitle = "Nos articles";
const String searchResultCount = "résultat(s)";
const String searchEmptyTitle = "Aucun résultat";
const String searchEmptySubtitle =
    "Essayez un autre mot-clé ou une autre catégorie.";

/// Accueil
const String bannerTitle = "Vendez en 3 étapes";
const String bannerSubtitle = "Photos, prix, état";
const String bannerAction = "Publier";
const String sectionNew = "Nouveautés pour vous";
const String sectionSeeAll = "Voir tout";

/// Catégories
const String categoryAll = "Tout";
const String categoryElectronics = "Électronique";
const String categoryFashion = "Mode";
const String categoryHome = "Maison";
const String categoryBeauty = "Beauté";
const String categorySport = "Sport";

/// Fiche produit / fiche service
const String detailBackLabel = "Retour";
const String detailTitle = "Détail";
const String detailDescription = "Description";
const String detailSeller = "Vendeur";
const String detailDelivery = "Livraison estimée";
const String detailStockAlert = "Plus que %s en stock";
const String detailStockIn = "En stock (%s)";
const String detailAddToCart = "Ajouter au panier";
const String detailBuyNow = "Acheter";
const String detailAdded = "Ajouté au panier";
const String detailQuantity = "Quantité";
const String detailRequestService = "Demander ce service";
const String detailVerifiedSeller = "vendeur vérifié";
const String detailVerifiedProvider = "prestataire vérifié";

/// Carte livraison (produit) / prestation (service) — %s = ville
const String detailDeliveryTitle = "Livraison à %s";
const String detailDeliveryValue = "%s · dès %s FCFA";
const String detailServiceTitle = "Prestation à %s";
const String detailServiceNotice =
    "Le prestataire confirme sa disponibilité après votre demande";

/// Badge « Service » sur les cartes du catalogue
const String badgeService = "Service";

/// Demande de service (formulaire)
const String requestTitle = "Demander ce service";
const String requestCountryLabel = "Pays";
const String requestCountryTogo = "Togo +228";
const String requestCountryBenin = "Bénin +229";
const String requestDateLabel = "Date souhaitée";
const String requestDateHint = "jj / mm / aaaa";
const String requestSlotLabel = "Créneau";
const String requestSlotMorning = "Matin";
const String requestSlotAfternoon = "Après-midi";
const String requestSlotEvening = "Soir";
const String requestPlaceLabel = "Lieu de la prestation";
const String requestPlaceHome = "Chez moi";
const String requestPlaceProvider = "Chez le prestataire";
const String requestPlaceRemote = "À distance";
const String requestDistrictHint = "Quartier ou repère (optionnel)";
const String requestPhoneLabel = "Téléphone de contact";
const String requestPhoneHintTogo = "+228 90 00 00 00";
const String requestPhoneHintBenin = "+229 97 00 00 00";
const String requestMessageLabel = "Votre demande";
const String requestMessageHint =
    "Décrivez votre besoin : problème, modèle, nombre de personnes...";
const String requestFeeNote =
    "Tarif indicatif %s FCFA · paiement après confirmation du prestataire "
    "(règle de démonstration, à valider avec le client)";
const String requestMissing =
    "À compléter : la date, le créneau, le lieu, votre téléphone et votre demande.";
const String requestSubmit = "Envoyer la demande";
const String requestSending = "Envoi de la demande...";
const String requestSendingHint = "Le prestataire est notifié";

/// Confirmation et suivi de la demande de service
const String requestSuccessHeader = "Demande de service";
const String requestSuccessTitle = "Demande envoyée !";
const String requestSuccessSubtitle =
    "Le prestataire doit confirmer sa disponibilité. "
    "Vous serez notifié de sa réponse.";
const String requestRefPrefix = "N° RS-%s";
const String requestStatusWaiting = "En attente du prestataire";
const String requestStatusConfirmed = "Confirmée par le prestataire";
const String requestStatusScheduled = "Prestation planifiée";
const String requestStatusDone = "Prestation réalisée";
const String requestRowService = "Service";
const String requestRowDate = "Date souhaitée";
const String requestRowPlace = "Lieu";
const String requestRowContact = "Contact";
const String requestRowMessage = "Votre demande";
const String requestPayNote =
    "Tarif indicatif %s FCFA · à régler seulement après confirmation "
    "du prestataire. Aucun paiement n’a été effectué.";
const String requestDemoRule = "Règle de démonstration, à valider avec le client.";
const String requestTrackingTitle = "Suivi de la demande";
const String trackingSent = "Demande envoyée";
const String trackingConfirmed = "Confirmée par le prestataire";
const String trackingScheduled = "Prestation planifiée";
const String trackingDone = "Prestation réalisée";
const String requestSimulateNext = "Simuler l’étape suivante";

/// Panier
const String cartTitle = "Mon panier";
const String cartEmptyTitle = "Votre panier est vide";
const String cartEmptySubtitle =
    "Explorez les annonces et ajoutez vos coups de cœur.";
const String cartEmptyAction = "Voir les annonces";
const String cartSubtotal = "Sous-total";
const String cartShipping = "Livraison";
const String cartShippingPending = "Calculée à l'étape suivante";
const String cartCheckout = "Passer la commande";
const String cartTotal = "Total";
const String cartRemove = "Retirer";

/// Compte
const String accountTitle = "Mon compte";
const String accountMenuAds = "Mes annonces";
const String accountMenuOrders = "Commandes";
const String accountMenuFavorites = "Favoris";
const String accountMenuAddresses = "Adresses de livraison";
const String accountMenuPayment = "Moyens de paiement";
const String accountMenuHelp = "Aide et support";
const String accountMenuSettings = "Paramètres";
const String accountLogout = "Déconnexion";
const String accountLogoutConfirm = "Voulez-vous vraiment vous déconnecter ?";
const String accountLogoutYes = "Se déconnecter";
const String accountLogoutNo = "Annuler";
const String accountAdsCount = "annonces";
const String accountSalesCount = "ventes";
const String accountRating = "note moyenne";

/// Profil (onglet) — état visiteur
const String profileTitle = "Compte";
const String profileWelcomeTitle = "Bienvenue sur Bazar Deluxe";
const String profileWelcomeSubtitle =
    "Connectez-vous pour gérer vos achats, vos annonces et vos informations personnelles.";
const String profileLoginAction = "Se connecter";
const String profileRegisterAction = "Créer un compte";
const String profileDualSpaceTitle = "Un compte, deux espaces";
const String profileDualSpaceSubtitle =
    "Utilisez le même compte pour acheter des produits, publier des annonces ou proposer des services.";

/// Profil connecté (onglet Compte) — maquette « Mon profil »
const String profileConnectedTitle = "Mon profil";
const String profileSellerLabel = "Profil vendeur Bazar Deluxe";
const String profileStatAds = "Articles";
const String profileStatFollowers = "Abonnés";
const String profileStatFollowing = "Suivis";
const String profileEditAction = "Modifier";
const String profileShareAction = "Partager";
const String profileDashboardAction = "Tableau de bord";
const String profileViewsNote = "0 vues au cours des 30 derniers jours.";
const String profileUpdatedToast = "Profil mis à jour";
const String profileQuickPublish = "Publier une annonce";
const String profileQuickFavorites = "Mes favoris";
const String profileSessionsAction = "Sessions de connexion";

/// Modifier le profil — maquette « Modifier le profil »
const String editProfileTitle = "Modifier le profil";
const String editProfilePhotoAction = "Modifier la photo";
const String editProfilePhotoRemove = "Retirer";
const String editProfilePhotoNote =
    "Photo JPG, PNG ou WebP · 5 Mo maximum · galerie ou appareil photo";
const String editProfileNameLabel = "Nom";
const String editProfileUsernameLabel = "Nom d'utilisateur";
const String editProfileUsernameNote =
    "Votre identifiant public commençant par @.";
const String editProfileCategoryLabel = "Catégorie";
const String editProfileWebsiteLabel = "Site Web";
const String editProfileCountryLabel = "Pays";
const String editProfilePhoneLabel = "Téléphone";
const String editProfilePhotoUpdated = "Photo de profil mise à jour";
const String editProfileSave = "Enregistrer";

/// Sessions de connexion — maquette « Sessions de connexion »
const String sessionsTitle = "Sessions de connexion";
const String sessionsDevicesTitle = "Appareils connectés";
const String sessionsCurrentDevice = "Cet appareil";
const String sessionsCurrentDeviceSub = "Session active sur ce navigateur";
const String sessionsActiveBadge = "Active";
const String sessionsOtherDevice = "Android · autre appareil (exemple)";
const String sessionsOtherDeviceSub =
    "Session fictive pour illustrer la gestion des appareils";
const String sessionsExampleBadge = "Exemple";
const String sessionsRevoke = "Révoquer";
const String sessionsNote =
    "Les autres appareils ne sont pas synchronisés dans cette maquette locale. "
    "Les sessions distantes seront reliées à Firebase dans l'application réelle.";
const String sessionsSecurityTitle = "Sécurité du compte";
const String sessionsLogoutDevice = "Se déconnecter de cet appareil";

/// Authentification (depuis l'onglet Profil)
const String authSecureBadge = "Espace sécurisé";
const String authCountryLabel = "Pays / indicatif";
const String authCountryTogo = "Togo +228";
const String authCountryBenin = "Bénin +229";
const String authPhoneLabel = "Numéro de téléphone";
const String authPhoneHint = "Ex. +229 90 00 00 00";
const String authEmailLabel = "Adresse e-mail";
const String authEmailHint = "vous@exemple.com";
const String authPhoneHelper =
    "Indicatif sélectionné : %s. Vous pouvez aussi saisir directement +228 ou +229 ; le pays sera reconnu.";
const String authPasswordLabel = "Mot de passe";
const String authPasswordHint = "Votre mot de passe";
const String authForgotPassword = "Mot de passe oublié ?";

/// Connexion
const String loginTitle = "Heureux de vous revoir";
const String loginSubtitle =
    "Connectez-vous pour retrouver vos achats, vos annonces et vos demandes.";
const String loginSubmit = "Se connecter";
const String loginNote =
    "Connexion possible avec le numéro de téléphone ou l'adresse e-mail, suivie d'une vérification OTP.";
const String loginNoAccount = "Vous n'avez pas encore de compte ?";
const String loginCreateAccount = "Créer un compte";

/// Créer un compte
const String registerTitle = "Créer un compte";
const String registerSubtitle =
    "Un seul compte pour acheter et vendre sur Bazar Deluxe.";
const String registerNameLabel = "Nom complet";
const String registerNameHint = "Ex. Kossi Mensah";
const String registerCountryLabel = "Pays d'inscription";
const String registerMethodLabel = "Méthode de création du compte";
const String registerPasswordHint = "8 caractères minimum";
const String registerConfirmLabel = "Confirmer le mot de passe";
const String registerConfirmHint = "Répétez le mot de passe";
const String registerOtpNote =
    "Le code OTP sera associé au numéro de téléphone.";
const String registerTerms =
    "En créant un compte, vous acceptez les conditions d'utilisation et la politique de confidentialité.";
const String registerSubmit = "Créer mon compte";
const String registerHasAccount = "Vous avez déjà un compte ?";
const String registerSignIn = "Se connecter";

/// Récupérer mon compte
const String recoverTitle = "Récupérer mon compte";
const String recoverSubtitle =
    "Choisissez le téléphone ou l'e-mail associé à votre compte.";
const String recoverSubmit = "Recevoir un code de vérification";

/// Messages de démonstration (authentification)
const String authLoginDemo = "Connexion simulée · prototype";
const String authRegisterDemo = "Compte créé · prototype";
const String authRecoverDemo = "Code de vérification simulé · prototype";


/// Publier (annonce en 3 étapes)
const String publishTitle = "Publier";
const String publishStep1 = "1 · Type";
const String publishStep2 = "2 · Détails";
const String publishStep3 = "3 · Aperçu";
const String publishTypeTitle = "Que souhaitez-vous publier ?";
const String publishTypeSubtitle =
    "Vous utilisez le même compte pour acheter et vendre.";
const String publishDraftBadge = "Brouillon auto";
const String publishChangeType = "Changer de type";
const String publishContinuePreview = "Continuer vers l’aperçu";
const String publishPreviewTitle = "Prévisualisation";
const String publishPreviewInfo =
    "Voici comment les acheteurs verront votre annonce. "
    "Elle ne sera visible qu’après avoir appuyé sur « Publier ».";
const String publishSummaryTitle = "Résumé";
const String publishSummaryType = "Type";
const String publishSummaryDescription = "Description";
const String publishEdit = "Modifier";
const String publishConfirmTitle = "Publier votre annonce ?";
const String publishConfirmMessage =
    "Voulez-vous confirmer la publication de votre annonce ?";
const String publishAllFieldsFilled =
    "Tous les champs obligatoires sont remplis.";
const String publishMissingPhysical =
    "À compléter : une photo, un titre, une catégorie, un prix, une description (10 car. min.)";
const String publishMissingDigital =
    "À compléter : un titre, une catégorie, un prix, une description (10 car. min.)";
const String publishMissingService =
    "À compléter : un titre, une catégorie, un tarif, une description (10 car. min.)";
const String publishPhotosLabel = "Photos";
const String publishPhotosOrderHint =
    "la première est la photo principale · ‹ › pour réorganiser";
const String publishPhotoAdd = "Ajouter";
const String publishCategoryLabel = "Catégorie";
const String publishSubmit = "Publier l’annonce";
const String publishPublishedTitle = "Annonce publiée !";
const String publishPublishedMessage =
    "Elle est maintenant visible dans l’accueil et la recherche.";
const String publishViewAd = "Voir mon annonce";
const String publishBackHome = "Retour à l’accueil";
const String myAnnouncementTitle = "Mon annonce";
const String myAnnouncementPlaceholder = "Détails de votre annonce";

/// Commandes (onglet « Activité »)
const String ordersTitle = "Mes commandes";
const String ordersEmptyTitle = "Aucune commande pour le moment";
const String ordersEmptySubtitle =
    "Vos achats et demandes de service apparaîtront ici.";
const String ordersEmptyAction = "Voir les annonces";
const String ordersCartAction = "Panier";
const String ordersServiceRef = "Service · N° %s";
const String ordersProductRef = "Commande · N° %s";

/// Parcours d'achat — étape 1 : livraison
const String deliveryTitle = "Livraison";
const String deliveryCountryLabel = "Pays";
const String deliveryCityLabel = "Ville";
const String deliveryCityHint = "Choisir une ville";
const String deliveryAddressLabel = "Adresse de livraison";
const String deliveryAddressHint = "Ex. Tokoin, près du marché";
const String deliveryGeoAction = "Utiliser ma position";
const String deliveryGeoFound = "Position détectée : Lomé, Tokoin";
const String deliveryPhoneLabel = "Téléphone du destinataire";
const String deliveryPhoneHint = "68 79 80 90 98";
const String deliveryModeLabel = "Mode de livraison";
const String deliveryHome = "À domicile";
const String deliveryHomeDelay = "24 à 48 h";
const String deliveryRelay = "Point relais";
const String deliveryRelayHint = "Retrait à Lomé centre";
const String deliveryNoteHint = "Note pour le livreur (optionnel)";
const String deliveryTotalLabel = "Total (livraison incluse)";
const String deliveryContinue = "Continuer vers le paiement";
const String deliveryMissing =
    "À compléter : l’adresse de livraison et le téléphone du destinataire.";

/// Parcours d'achat — étape 2 : paiement
const String paymentTitle = "Paiement";
const String paymentOptionCod = "Paiement à la livraison";
const String paymentOptionCodSub = "Payez en espèces au livreur";
const String paymentOptionMobile = "Mobile Money";
const String paymentOptionMobileSub = "Payez depuis votre téléphone";
const String paymentOptionWallet = "Portefeuille Bazar Deluxe";
const String paymentOptionWalletSub = "Solde : 0 FCFA";
const String paymentWalletDisabled = "Solde insuffisant pour cet achat";
const String paymentOperatorTMoney = "T-Money";
const String paymentOperatorFlooz = "Flooz (Moov Money Flooz)";
const String paymentNumberLabelTMoney = "Numéro T-Money";
const String paymentNumberLabelFlooz = "Numéro Flooz";
const String paymentNumberHint = "+228 90 00 00 00";
const String paymentSubtotal = "Sous-total";
const String paymentShipping = "Livraison";
const String paymentTotal = "Total";
const String paymentPrototypeNote =
    "Prototype : aucun paiement réel n’est effectué.";
const String paymentPay = "Payer %s FCFA";
const String paymentMissing = "À compléter : le numéro Mobile Money.";
const String paymentSending = "Traitement du paiement...";
const String paymentSendingHint = "Vérification avec l’opérateur…";

/// Parcours d'achat — étape 3 : confirmation et suivi de commande
const String orderTrackingTitle = "Suivi de commande";
const String orderConfirmedTitle = "Commande confirmée !";
const String orderConfirmedSubtitle = "Merci, le vendeur est prévenu.";
const String orderRefProduct = "N° BD-%s";
const String orderRefService = "N° RS-%s";
const String orderRowArticle = "Article";
const String orderRowDelivery = "Livraison";
const String orderRowPayment = "Paiement";
const String orderRowAddress = "Adresse";
const String orderTotalLabel = "Total";
const String orderCodeTitle = "Code de confirmation";
const String orderCodeHint = "À donner à la livreur lors de la remise du colis.";
const String orderTrackingStepsTitle = "Suivi";
const String orderStepReceived = "Commande reçue";
const String orderStepPaid = "Paiement confirmé";
const String orderStepToAssign = "Livraison à attribuer";
const String orderStepCourier = "Livreur affecté";
const String orderStepPicked = "Colis récupéré";
const String orderStepShipping = "En cours de livraison";
const String orderStepDelivered = "Livré";

/// Notifications (page avec retour)
const String notificationsTitle = "Notifications";
const String notificationsMarkAll = "Tout lire";
const String notificationsMarkedAll =
    "Toutes les notifications ont été marquées comme lues";
const String notificationsAlreadyRead =
    "Toutes les notifications sont déjà lues";
const String notificationsFilterAll = "Tout";
const String notificationsEmptyTitle = "Aucune notification";
const String notificationsEmptySubtitle =
    "Vous êtes à jour dans cette catégorie.";
// const String notificationsPrototypeNote =
//     "Notifications affichées dans le prototype : les notifications push ne sont pas connectées.";

/// Libellés temporels des notifications
const String notifTimeInstant = "À l'instant";
const String notifTimeToday = "Aujourd'hui";
const String notifTimeYesterday = "Hier";
const String notifTimeMonday = "Lun.";
const String notifTimeSunday = "Dim.";
const String notifTimeSaturday = "Sam.";

/// Contenus des notifications (maquette)
const String notifPaymentRegistered = "Paiement enregistré";
const String notifPaymentRegisteredDesc =
    "Le statut de votre paiement est disponible dans le suivi.";
const String notifOrderConfirmed = "Commande confirmée";
const String notifOrderConfirmed5334 =
    "Votre commande BD-5334 a bien été enregistrée.";
const String notifOrderConfirmed2841 =
    "Votre commande BD-2841 a bien été enregistrée.";
const String notifReservationSent = "Demande de réservation envoyée";
const String notifReservationSentDesc =
    "Votre demande a été transmise au prestataire.";
const String notifStatusUpdate = "Mise à jour du statut";
const String notifStatusUpdateDesc =
    "Prestation réalisée · consultez le suivi pour plus de détails.";
const String notifWelcome = "Bienvenue sur Bazar Deluxe";
const String notifWelcomeDesc =
    "Votre espace personnel est prêt. Vous pouvez acheter et vendre avec la même compte.";
const String notifPaymentPending = "Paiement en attente";
const String notifPaymentPendingDesc =
    "Retrouvez le statut de votre paiement dans le suivi de commande.";
const String notifPaymentReminder = "Rappel de paiement";
const String notifPaymentReminderDesc =
    "Une échéance de démonstration approche. Consultez le détail de votre commande.";
const String notifDeliveryUpdate = "Mise à jour de livraison";
const String notifDeliveryUpdateDesc =
    "Votre colis est maintenant pris en charge par le livreur.";
const String notifReservationReceived = "Demande de réservation reçue";
const String notifReservationReceivedDesc =
    "Un prestataire doit confirmer la disponibilité du créneau demandé.";
const String notifNewMessage = "Nouveau message";
const String notifNewMessageDesc =
    "Vous avez reçu un message au sujet d'une annonce.";
const String notifNewQuestion = "Nouvelle question sur votre annonce";
const String notifNewQuestionDesc =
    "Un acheteur souhaite obtenir davantage de précisions.";
const String notifReturnUpdate = "Demande de retour mise à jour";
const String notifReturnUpdateDesc =
    "Le statut de votre demande a évolué.";
const String notifPromoOffer = "Une offre à découvrir";
const String notifPromoOfferDesc =
    "Consultez les nouveautés et offres disponibles sur Bazar Deluxe.";
const String notifFavoriteChanged = "Un favori a évolué";
const String notifFavoriteChangedDesc =
    "Un article enregistré peut avoir changé de prix ou être de nouveau disponible.";

/// Divers
const String leaveTitle = "Quitter ?";
const String leaveMessage = "Voulez-vous quitter cette page ?";
const String confirm = "Confirmer";
const String cancel = "Annuler";
const String seeMore = "Voir tout";
const String comingSoon = "Bientôt disponible";
