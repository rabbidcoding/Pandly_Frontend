import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('es', 'MX'),
    Locale('fr'),
    Locale('pt'),
    Locale('pt', 'BR')
  ];

  /// Official product name.
  ///
  /// In en, this message translates to:
  /// **'Pandly'**
  String get appName;

  /// Tagline shown on splash and home screens.
  ///
  /// In en, this message translates to:
  /// **'Social & Roleplay Experience'**
  String get appTagline;

  /// Navigation item label for Home tab.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// Navigation item label for Explore tab.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get navExplore;

  /// Navigation item label for Create tab.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get navCreate;

  /// Navigation item label for Chat tab.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get navChat;

  /// Navigation item label for Profile tab.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// Placeholder in the adaptive superellipse dock composer.
  ///
  /// In en, this message translates to:
  /// **'Write your roleplay or message…'**
  String get composerPlaceholder;

  /// Label for send message action.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get sendAction;

  /// Title for expanded utility tools.
  ///
  /// In en, this message translates to:
  /// **'Utility Deck'**
  String get utilityDeckTitle;

  /// Roleplay tool for rolling dice.
  ///
  /// In en, this message translates to:
  /// **'Dice Roll'**
  String get toolDice;

  /// Roleplay tool for voice.
  ///
  /// In en, this message translates to:
  /// **'Voice Note'**
  String get toolVoice;

  /// Roleplay tool for soundscapes.
  ///
  /// In en, this message translates to:
  /// **'Atmosphere Sound'**
  String get toolMusic;

  /// Sticker reaction tool.
  ///
  /// In en, this message translates to:
  /// **'Red Panda Reaction'**
  String get toolSticker;

  /// Greeting on home dashboard.
  ///
  /// In en, this message translates to:
  /// **'Welcome back, {username}'**
  String welcomeGreeting(String username);

  /// Count of active roleplay sessions.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No active sessions} =1{1 active roleplay session} other{{count} active roleplay sessions}}'**
  String activeSessions(int count);

  /// Heading for roleplay worlds section.
  ///
  /// In en, this message translates to:
  /// **'Explore Worlds'**
  String get worldHeading;

  /// Label for language picker.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get switchLanguage;

  /// Search hint on Home Screen.
  ///
  /// In en, this message translates to:
  /// **'Search worlds, people, or stories'**
  String get homeSearchHint;

  /// Online user status indicator.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get homeOnlineStatus;

  /// Popular posts section heading.
  ///
  /// In en, this message translates to:
  /// **'Popular posts'**
  String get popularPostsHeading;

  /// Popular circles section heading.
  ///
  /// In en, this message translates to:
  /// **'Popular circles'**
  String get popularCirclesHeading;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'es', 'fr', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'es':
      {
        switch (locale.countryCode) {
          case 'MX':
            return AppLocalizationsEsMx();
        }
        break;
      }
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
