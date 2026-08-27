// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Pandly';

  @override
  String get appTagline => 'Experiência Social e Roleplay';

  @override
  String get navHome => 'Início';

  @override
  String get navExplore => 'Explorar';

  @override
  String get navCreate => 'Criar';

  @override
  String get navChat => 'Chat';

  @override
  String get navProfile => 'Perfil';

  @override
  String get composerPlaceholder => 'Escreva seu roleplay ou mensagem…';

  @override
  String get sendAction => 'Enviar';

  @override
  String get utilityDeckTitle => 'Painel de Utilidades';

  @override
  String get toolDice => 'Rolar Dado';

  @override
  String get toolVoice => 'Nota de Voz';

  @override
  String get toolMusic => 'Ambiente Sonoro';

  @override
  String get toolSticker => 'Reação Panda Vermelho';

  @override
  String welcomeGreeting(String username) {
    return 'Boas-vindas, $username';
  }

  @override
  String activeSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessões de roleplay ativas',
      one: '1 sessão de roleplay ativa',
      zero: 'Nenhuma sessão ativa',
    );
    return '$_temp0';
  }

  @override
  String get worldHeading => 'Explorar Mundos';

  @override
  String get switchLanguage => 'Idioma';

  @override
  String get homeSearchHint => 'Search worlds, people, or stories';

  @override
  String get homeOnlineStatus => 'Online';

  @override
  String get popularPostsHeading => 'Popular posts';

  @override
  String get popularCirclesHeading => 'Popular circles';
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get appName => 'Pandly';

  @override
  String get appTagline => 'Experiência Social e Roleplay';

  @override
  String get navHome => 'Início';

  @override
  String get navExplore => 'Explorar';

  @override
  String get navCreate => 'Criar';

  @override
  String get navChat => 'Chat';

  @override
  String get navProfile => 'Perfil';

  @override
  String get composerPlaceholder => 'Escreva seu roleplay ou mensagem…';

  @override
  String get sendAction => 'Enviar';

  @override
  String get utilityDeckTitle => 'Painel de Utilidades';

  @override
  String get toolDice => 'Rolar Dado';

  @override
  String get toolVoice => 'Nota de Voz';

  @override
  String get toolMusic => 'Ambiente Sonoro';

  @override
  String get toolSticker => 'Reação Panda Vermelho';

  @override
  String welcomeGreeting(String username) {
    return 'Boas-vindas, $username';
  }

  @override
  String activeSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessões de roleplay ativas',
      one: '1 sessão de roleplay ativa',
      zero: 'Nenhuma sessão ativa',
    );
    return '$_temp0';
  }

  @override
  String get worldHeading => 'Explorar Mundos';

  @override
  String get switchLanguage => 'Idioma';
}
