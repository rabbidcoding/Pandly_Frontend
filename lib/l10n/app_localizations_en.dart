// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Pandly';

  @override
  String get appTagline => 'Social & Roleplay Experience';

  @override
  String get navHome => 'Home';

  @override
  String get navExplore => 'Explore';

  @override
  String get navCreate => 'Create';

  @override
  String get navChat => 'Chat';

  @override
  String get navProfile => 'Profile';

  @override
  String get composerPlaceholder => 'Write your roleplay or message…';

  @override
  String get sendAction => 'Send';

  @override
  String get utilityDeckTitle => 'Utility Deck';

  @override
  String get toolDice => 'Dice Roll';

  @override
  String get toolVoice => 'Voice Note';

  @override
  String get toolMusic => 'Atmosphere Sound';

  @override
  String get toolSticker => 'Red Panda Reaction';

  @override
  String welcomeGreeting(String username) {
    return 'Welcome back, $username';
  }

  @override
  String activeSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active roleplay sessions',
      one: '1 active roleplay session',
      zero: 'No active sessions',
    );
    return '$_temp0';
  }

  @override
  String get worldHeading => 'Explore Worlds';

  @override
  String get switchLanguage => 'Language';

  @override
  String get homeSearchHint => 'Search worlds, people, or stories';

  @override
  String get homeOnlineStatus => 'Online';

  @override
  String get popularPostsHeading => 'Popular posts';

  @override
  String get popularCirclesHeading => 'Popular circles';
}
