import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/graphics/shader_warmup_service.dart';
import 'core/theme/pandly_theme.dart';
import 'features/home/presentation/screens/home_screen.dart';
import 'l10n/app_localizations.dart';
import 'localization/locale_controller.dart';
import 'shared/widgets/error_state_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    if (kDebugMode) {
      debugPrint(details.toString());
    }
  };

  PlatformDispatcher.instance.onError = (error, stack) {
    if (kDebugMode) {
      debugPrint('PlatformDispatcher.onError: $error\n$stack');
    }
    return true;
  };

  ErrorWidget.builder = (details) => Material(
        color: Colors.transparent,
        child: ErrorStateView(details: details),
      );

  runApp(
    const ProviderScope(
      child: PandlyApp(),
    ),
  );
}

class PandlyApp extends ConsumerWidget {
  const PandlyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLocale = ref.watch(localeProvider);

    return NeumorphicTheme(
      themeMode: ThemeMode.dark,
      theme: const NeumorphicThemeData(
        baseColor: Color(0xFFFFFFFF),
        lightSource: LightSource.topLeft,
        depth: 8,
        intensity: 0.8,
      ),
      darkTheme: const NeumorphicThemeData(
        baseColor: Color(0xFF1C1C1E),
        lightSource: LightSource.topLeft,
        depth: 6,
        intensity: 0.85,
      ),
      child: MaterialApp(
        title: 'Pandly Preview',
        debugShowCheckedModeBanner: false,
        theme: PandlyTheme.darkTheme,
        locale: currentLocale,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: const ShaderWarmupOverlay(
          child: HomeScreen(),
        ),
      ),
    );
  }
}
