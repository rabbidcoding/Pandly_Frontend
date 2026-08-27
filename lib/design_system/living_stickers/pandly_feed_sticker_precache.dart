import 'dart:async';
import 'package:flutter/widgets.dart';

abstract final class PandlyFeedStickerPrecache {
  static Future<void> precacheStickers(
    BuildContext context,
    List<String> assetPaths,
  ) async {
    for (final path in assetPaths) {
      await precacheImage(AssetImage(path), context);
    }
  }
}
