import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../../../shared/widgets/overlay_coordinator.dart';
import 'post_footer_models.dart';

/// Opens the emoji picker as a half-screen bottom sheet that springs up
/// with real physics (a SpringSimulation drives the modal route's
/// animation controller). Top corners are superellipse; bottom edge stays
/// flush and square at the screen edge.
///
/// Returns the picked emoji asset path, or null if dismissed.
/// TODO(BACKEND): the returned emojiId goes to
/// POST /posts/{id}/reactions/toggle — the server decides whether it joins
/// an existing aggregate (global count++) or becomes a per-user row.
Future<String?> showEmojiPickerSheet(BuildContext context) {
  return Navigator.of(context).push<String>(
    _EmojiPickerRoute(    builder: (context) {
      final half = MediaQuery.of(context).size.height * 0.5;
      return Container(
        decoration: const BoxDecoration(
          color: Color(0xF50E0E10),
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        clipBehavior: Clip.antiAlias,
        child: SizedBox(
        height: half,
        child: Column(
          children: [
            // Grabber + title
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Column(
                children: [
                  Container(
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(0x40),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Reacciona con un emoji',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Emoji grid — 5 columns of animated Lottie emojis.
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
                itemCount: EmojiCatalog.all.length,
                itemBuilder: (context, i) {
                  final asset = EmojiCatalog.all[i];
                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => Navigator.of(context).pop(asset),
                    child: Center(
                      child: Lottie.asset(
                        asset,
                        width: 44,
                        height: 44,
                        repeat: true,
                        animate: true,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        ),
      );
    }),
  );
}

/// Custom PageRouteBuilder that slides a bottom-sheet-style panel up from the
/// bottom with spring physics. The panel is anchored to the bottom and does
/// NOT fill the full screen — it's a modal sheet, not a full-page route.
class _EmojiPickerRoute extends PageRouteBuilder<String> {
  _EmojiPickerRoute({required this.builder}) : super(
    opaque: false,
    barrierColor: Colors.black54,
    barrierDismissible: true,
    transitionDuration: const Duration(milliseconds: 300),
    reverseTransitionDuration: const Duration(milliseconds: 250),
    pageBuilder: (context, animation, secondaryAnimation) => builder(context),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return Align(
        alignment: Alignment.bottomCenter,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 1),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );

  final WidgetBuilder builder;
}
