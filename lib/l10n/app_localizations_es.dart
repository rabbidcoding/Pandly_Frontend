// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Pandly';

  @override
  String get appTagline => 'Experiencia Social y Roleplay';

  @override
  String get navHome => 'Inicio';

  @override
  String get navExplore => 'Explorar';

  @override
  String get navCreate => 'Crear';

  @override
  String get navChat => 'Chat';

  @override
  String get navProfile => 'Perfil';

  @override
  String get composerPlaceholder => 'Escribe tu roleplay o mensaje…';

  @override
  String get sendAction => 'Enviar';

  @override
  String get utilityDeckTitle => 'Panel de Utilidades';

  @override
  String get toolDice => 'Tirar Dado';

  @override
  String get toolVoice => 'Nota de Voz';

  @override
  String get toolMusic => 'Ambiente Sonoro';

  @override
  String get toolSticker => 'Reacción Panda Rojo';

  @override
  String welcomeGreeting(String username) {
    return 'Hola de nuevo, $username';
  }

  @override
  String activeSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesiones de roleplay activas',
      one: '1 sesión de roleplay activa',
      zero: 'Sin sesiones activas',
    );
    return '$_temp0';
  }

  @override
  String get worldHeading => 'Explorar Mundos';

  @override
  String get switchLanguage => 'Idioma';

  @override
  String get homeSearchHint => 'Busca mundos, personas o historias';

  @override
  String get homeOnlineStatus => 'En línea';

  @override
  String get popularPostsHeading => 'Posts populares';

  @override
  String get popularCirclesHeading => 'Círculos populares';
}

/// The translations for Spanish Castilian, as used in Mexico (`es_MX`).
class AppLocalizationsEsMx extends AppLocalizationsEs {
  AppLocalizationsEsMx() : super('es_MX');

  @override
  String get appName => 'Pandly';

  @override
  String get appTagline => 'Experiencia Social y Roleplay';

  @override
  String get navHome => 'Inicio';

  @override
  String get navExplore => 'Explorar';

  @override
  String get navCreate => 'Crear';

  @override
  String get navChat => 'Chat';

  @override
  String get navProfile => 'Perfil';

  @override
  String get composerPlaceholder => 'Escribe tu roleplay o mensaje…';

  @override
  String get sendAction => 'Enviar';

  @override
  String get utilityDeckTitle => 'Panel de Utilidades';

  @override
  String get toolDice => 'Tirar Dado';

  @override
  String get toolVoice => 'Nota de Voz';

  @override
  String get toolMusic => 'Ambiente Sonoro';

  @override
  String get toolSticker => 'Reacción Panda Rojo';

  @override
  String welcomeGreeting(String username) {
    return '¡Qué onda, $username!';
  }

  @override
  String activeSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesiones de roleplay activas',
      one: '1 sesión de roleplay activa',
      zero: 'Sin sesiones activas',
    );
    return '$_temp0';
  }

  @override
  String get worldHeading => 'Explorar Mundos';

  @override
  String get switchLanguage => 'Idioma';
}
