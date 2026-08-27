// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Pandly';

  @override
  String get appTagline => 'Expérience Sociale & Jeu de Rôle';

  @override
  String get navHome => 'Accueil';

  @override
  String get navExplore => 'Explorer';

  @override
  String get navCreate => 'Créer';

  @override
  String get navChat => 'Chat';

  @override
  String get navProfile => 'Profil';

  @override
  String get composerPlaceholder => 'Rédigez votre message ou jeu de rôle…';

  @override
  String get sendAction => 'Envoyer';

  @override
  String get utilityDeckTitle => 'Panneau d\'outils';

  @override
  String get toolDice => 'Lancer le dé';

  @override
  String get toolVoice => 'Note vocale';

  @override
  String get toolMusic => 'Ambiance sonore';

  @override
  String get toolSticker => 'Réaction Panda Rouge';

  @override
  String welcomeGreeting(String username) {
    return 'Bon retour, $username';
  }

  @override
  String activeSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions de jeu de rôle actives',
      one: '1 session de jeu de rôle active',
      zero: 'Aucune session active',
    );
    return '$_temp0';
  }

  @override
  String get worldHeading => 'Explorer les mondes';

  @override
  String get switchLanguage => 'Langue';

  @override
  String get homeSearchHint => 'Search worlds, people, or stories';

  @override
  String get homeOnlineStatus => 'Online';

  @override
  String get popularPostsHeading => 'Popular posts';

  @override
  String get popularCirclesHeading => 'Popular circles';
}
