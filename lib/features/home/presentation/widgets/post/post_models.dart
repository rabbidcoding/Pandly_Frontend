import 'package:flutter/material.dart';

/// ═══════════════════════════════════════════════════════════════════════
/// POST DATA MODELS + SMART FORMAT DETECTION
/// ═══════════════════════════════════════════════════════════════════════
///
/// TODO(BACKEND) — CONTRACT v1 (Pandly Posts)
///
/// GET /feed?cursor=…&limit=…
///   → 200 { posts: [PostDto], nextCursor: string? }
///   PostDto {
///     id, author { alias, username, avatarUrl, gender },
///     title, body,                       // full text; client previews it
///     images: [{ url, width, height }],  // dims REQUIRED for smart format
///     isCover: bool,                     // author pinned a cover image
///     publishedAt, reactions, comments…  // see post_footer_models.dart
///   }
///
/// The frontend derives the visual format purely from data — the server
/// never sends a "layoutType". See [detectPostFormat].
/// ═══════════════════════════════════════════════════════════════════════

@immutable
class PostAuthor {
  const PostAuthor({
    required this.alias,
    required this.username,
    required this.avatarAsset,
    this.genderSymbol,
    this.genderColor,
  });

  final String alias;
  final String username;
  final String avatarAsset;

  // TODO(BACKEND): gender enum from profile; client maps symbol+color.
  final String? genderSymbol;
  final Color? genderColor;
}

@immutable
class PostImage {
  const PostImage({
    required this.asset,
    required this.width,
    required this.height,
  });

  final String asset;

  /// Source pixel dimensions. TODO(BACKEND): provided by the CDN/upload
  /// pipeline. For local mockups they are precomputed. The single-image
  /// widgets ALSO runtime-verify via ImageStream (true frontend detection)
  /// in case the declared dims are missing or wrong.
  final int width;
  final int height;

  bool get isVertical => height > width;
}

/// The four visual post formats.
enum PostFormat { grid, cover, vertical, text }

/// ═══════════════════════════════════════════════════════════════════════
/// FORMAT DETECTION — deterministic, frontend-only:
///
///   1. [PostData.isCover] → cover layout. The cover is FORCED horizontal
///      (16:9 crop). If the source image is vertical the UI crops with
///      BoxFit.cover centered; TODO(UI): surface an "Ajustar imagen"
///      action so the author can pick the focal point or keep it vertical.
///
///   2. exactly 1 image:
///        • horizontal / square (w ≥ h) → cover layout
///        • vertical (h > w)            → vertical layout
///
///   3. 2..6 images → grid. Cell arrangement adapts to the count
///      (see PostImageGrid: 2-col, 3-col, 2×2, 3+2, 3+3).
///
///   4. 0 images → text-only (title + 4-paragraph preview).
///
///   >6 images → grid capped to first 6.
///   TODO(BACKEND): server caps uploads at 6; client truncates defensively.
/// ═══════════════════════════════════════════════════════════════════════
PostFormat detectPostFormat(PostData post) {
  if (post.isCover) return PostFormat.cover;
  switch (post.images.length) {
    case 0:
      return PostFormat.text;
    case 1:
      return post.images.first.isVertical
          ? PostFormat.vertical
          : PostFormat.cover;
    default:
      return PostFormat.grid;
  }
}

@immutable
class PostData {
  const PostData({
    required this.author,
    required this.title,
    required this.body,
    this.images = const <PostImage>[],
    this.isCover = false,
  });

  final PostAuthor author;

  /// Full post text. The preview block fades after N paragraphs.
  final String title;
  final String body;

  final List<PostImage> images;

  /// Author explicitly pinned a cover → forces the cover layout.
  final bool isCover;
}

/// ═══════════════════════════════════════════════════════════════════════
/// MOCKUP FEED — pure frontend demo data (backend offline).
/// TODO(BACKEND): replace with GET /feed; keep this list as seed fixtures.
/// ═══════════════════════════════════════════════════════════════════════
const List<PostData> mockPosts = <PostData>[
  // ── 1 · GRID 3+3 ──────────────────────────────────────────────────────
  PostData(
    author: PostAuthor(
      alias: 'Loona',
      username: '@loona.helluva',
      avatarAsset: 'assets/Post_Mockups/loona_profile.jpg',
      genderSymbol: '♀',
      genderColor: Color(0xFFFF2D55),
    ),
    title: 'Fanart dump de la semana 🔥',
    body:
        'Les traigo todo lo que acumulé estos días: la sesión de fotos de '
        'Miss Head, el fanart de gato que me tardé 4 horas, y el angry bird '
        'versión humana que dibujé a las 3 AM.\n'
        'Cualquier parecido con artistas que sí duermen es pura coincidencia. '
        'Pásenle al dump y díganme cuál guardan de fondo de pantalla.\n',
    images: [
      PostImage(
        asset: 'assets/Post_Mockups/miss_head_2.jpg',
        width: 495,
        height: 555,
      ),
      PostImage(
        asset: 'assets/Post_Mockups/miss_heed_gato_fanart.jpg',
        width: 680,
        height: 680,
      ),
      PostImage(
        asset: 'assets/Post_Mockups/pink_post.jpg',
        width: 736,
        height: 736,
      ),
      PostImage(
        asset: 'assets/Post_Mockups/gato_estrella.jpg',
        width: 735,
        height: 699,
      ),
      PostImage(
        asset: 'assets/Post_Mockups/rabbid_meme_3.jpg',
        width: 736,
        height: 736,
      ),
      PostImage(
        asset: 'assets/Post_Mockups/angry_bird_listening.jpg',
        width: 736,
        height: 553,
      ),
    ],
  ),

  // ── 2 · COVER (horizontal detectada) ─────────────────────────────────
  PostData(
    author: PostAuthor(
      alias: 'Lolbit',
      username: '@lolbit.fx',
      avatarAsset: 'assets/Post_Mockups/lolbit_profile.jpg',
      genderSymbol: '♀',
      genderColor: Color(0xFFB388FF),
    ),
    title: 'MEMELOLBIT',
    body:
        'Dedicatoria a Dan, Diaz y Husk — ustedes saben por qué. Este meme '
        'lo hicimos a las tantas y salió mejor de lo que esperaba.\n'
        'Si te ríes, debes compartirlo, es la ley del servidor.\n',
    images: [
      PostImage(
        asset: 'assets/Post_Mockups/meme_lolbit.jpg',
        width: 650,
        height: 339,
      ),
    ],
  ),

  // ── 3 · COVER (imagen horizontal → detectado automáticamente) ────────
  PostData(
    author: PostAuthor(
      alias: 'Aura Poderosa',
      username: '@aura.poderosa',
      avatarAsset: 'assets/Post_Mockups/aura_poderosa_profile.jpg',
      genderSymbol: '♀',
      genderColor: Color(0xFFFF2D55),
    ),
    title: 'VEN PA ACA ✨',
    body:
        'El aura de hoy estaba demasiado poderosa y este femboy no se iba a '
        'quedar quieto. Ven pa acá que te quiero contar un secreto.\n'
        'Spoiler del próximo post: viene con más brillo del que aguantan sus '
        'ojos. No digan que no les avisé.\n',
    images: [
      PostImage(
        asset: 'assets/Post_Mockups/femboy_ven_pa_aca.jpg',
        width: 736,
        height: 552,
      ),
    ],
  ),

  // ── 4 · VERTICAL (imagen vertical → detectado automáticamente) ───────
  PostData(
    author: PostAuthor(
      alias: 'Miss Heed',
      username: '@miss.heed',
      avatarAsset: 'assets/images/MISS_HEED.jpg',
      genderSymbol: '♀',
      genderColor: Color(0xFFFF2D55),
    ),
    title: 'Sesión oficial 📸',
    body:
        'La shoot de hoy salió exactamente como la tenía en la cabeza. Luz '
        'fría, mirada caliente, cero filtros.\n'
        'La versión completa va para los círculos privados esta noche. '
        'Los que saben, saben.\n',
    images: [
      PostImage(
        asset: 'assets/Post_Mockups/miss_head.jpg',
        width: 736,
        height: 881,
      ),
    ],
  ),

  // ── 5 · TEXTO (4 párrafos, sin imágenes) ─────────────────────────────
  PostData(
    author: PostAuthor(
      alias: 'Rabbid Coding',
      username: '@rabbid.dev',
      avatarAsset: 'assets/Post_Mockups/rabbid_coding_profile.jpg',
      genderSymbol: '♂',
      genderColor: Color(0xFF29B6F6),
    ),
    title: 'Bug del día: el fantasma del build',
    body:
        'Hoy el build fallaba sin razón aparente. Compilaba en mi máquina, '
        'fallaba en CI, y el error decía literalmente "undefined" en la '
        'línea que no existe.\n'
        'Dos horas después encontré al culpable: un import con mayúscula '
        'diferente. UNA mayúscula. El sistema de archivos no distingue, el '
        'compilador sí, y yo ya no distingo nada.\n'
        'Moral: no programen a las 3 AM, o programen solo memes como yo.\n'
        'Mañana subo el video del debug en vivo, con lágrimas incluidas. '
        'Se aceptan abrazos en los comentarios. 🐝\n',
  ),

  // ── 6 · GRID 2 (layout adaptativo de 2 columnas) ─────────────────────
  PostData(
    author: PostAuthor(
      alias: 'Charlie',
      username: '@charlie.morningstar',
      avatarAsset: 'assets/Post_Mockups/charlie_profile.jpg',
      genderSymbol: '♀',
      genderColor: Color(0xFFFF2D55),
    ),
    title: 'Rabbid memes dump 🐝',
    body:
        'Me sobraron estos dos memes del editor y no podían morir en mi '
        'galería. El primero es literalmente yo compilando.\n',
    images: [
      PostImage(
        asset: 'assets/Post_Mockups/rabbid_meme_1.jpg',
        width: 720,
        height: 436,
      ),
      PostImage(
        asset: 'assets/Post_Mockups/rabbid_meme_2.jpg',
        width: 720,
        height: 563,
      ),
    ],
  ),
];
