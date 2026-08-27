// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'Pandly';

  @override
  String get appTagline => 'Soziales & Rollenspiel-Erlebnis';

  @override
  String get navHome => 'Start';

  @override
  String get navExplore => 'Entdecken';

  @override
  String get navCreate => 'Erstellen';

  @override
  String get navChat => 'Chat';

  @override
  String get navProfile => 'Profil';

  @override
  String get composerPlaceholder =>
      'Schreibe deine Nachricht oder dein Rollenspiel…';

  @override
  String get sendAction => 'Senden';

  @override
  String get utilityDeckTitle => 'Werkzeug-Deck';

  @override
  String get toolDice => 'Würfeln';

  @override
  String get toolVoice => 'Sprachnachricht';

  @override
  String get toolMusic => 'Atmosphäre';

  @override
  String get toolSticker => 'Roter Panda Reaktion';

  @override
  String welcomeGreeting(String username) {
    return 'Willkommen zurück, $username';
  }

  @override
  String activeSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktive Rollenspiel-Sitzungen',
      one: '1 aktive Rollenspiel-Sitzung',
      zero: 'Keine aktiven Sitzungen',
    );
    return '$_temp0';
  }

  @override
  String get worldHeading => 'Welten entdecken';

  @override
  String get switchLanguage => 'Sprache';

  @override
  String get homeSearchHint => 'Search worlds, people, or stories';

  @override
  String get homeOnlineStatus => 'Online';

  @override
  String get popularPostsHeading => 'Popular posts';

  @override
  String get popularCirclesHeading => 'Popular circles';
}
