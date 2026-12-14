import 'package:force_india_web/core/api/api_endpoints.dart';

class SidebarEditionItem {
  final String id;
  final String title;
  final String bannerUrl;

  const SidebarEditionItem({
    required this.id,
    required this.title,
    this.bannerUrl = '',
  });

  String get href =>
      id.isNotEmpty ? '/archives/archives-post-$id' : '/old-editions';
}

class SidebarAdItem {
  final String title;
  final String imageUrl;
  final String path;

  const SidebarAdItem({
    required this.title,
    required this.imageUrl,
    this.path = '',
  });
}

class SidebarCategoryItem {
  final String name;
  final String slug;
  final int? postCount;

  const SidebarCategoryItem({
    required this.name,
    required this.slug,
    this.postCount,
  });

  String get label => postCount != null ? '$name ($postCount)' : name;
  String get href => slug.isNotEmpty ? '/category/$slug' : '/';
}

class SidebarStoreItem {
  final String title;
  final String thumbnailUrl;
  final String slug;

  const SidebarStoreItem({
    required this.title,
    required this.thumbnailUrl,
    required this.slug,
  });

  String get href => slug.isNotEmpty ? '/blog/$slug' : '/';
}

class SidebarPageData {
  // static const String _mediaBaseUrl = 'https://panel.forceindia.net';
  static const String _mediaBaseUrl = ApiEndpoints.siteBaseUrl;

  final List<SidebarEditionItem> currentPrintEditions;
  final List<SidebarAdItem> sideAds;
  final List<SidebarEditionItem> oldPrintEditions;
  final List<String> archiveYears;
  final List<SidebarCategoryItem> categories;
  final List<SidebarStoreItem> inStoreBooks;

  const SidebarPageData({
    this.currentPrintEditions = const [],
    this.sideAds = const [],
    this.oldPrintEditions = const [],
    this.archiveYears = const [],
    this.categories = const [],
    this.inStoreBooks = const [],
  });

  static String _resolveMedia(dynamic raw) {
    final clean = (raw ?? '').toString().trim().replaceAll('\\', '/');
    if (clean.isEmpty || clean.contains('default-image.png')) return '';
    if (clean.startsWith('http://') || clean.startsWith('https://')) {
      return Uri.encodeFull(clean);
    }
    final normalized = clean.startsWith('/') ? clean : '/$clean';
    return Uri.encodeFull('$_mediaBaseUrl$normalized');
  }

  static Map<String, dynamic> _unwrap(Map<String, dynamic> raw) {
    if (raw['DATA'] is Map) {
      return Map<String, dynamic>.from(raw['DATA'] as Map);
    }
    if (raw['data'] is Map) {
      return Map<String, dynamic>.from(raw['data'] as Map);
    }
    return raw;
  }

  factory SidebarPageData.fromApi(Map<String, dynamic> rawMap) {
    final map = _unwrap(rawMap);

    // 1. Current Print Edition (1 ya maximum 2 images)
    final currentEditions = <SidebarEditionItem>[];
    final rawCurrent = map['current_print_edition'];
    if (rawCurrent is List) {
      for (final item in rawCurrent.whereType()) {
        final m = Map<String, dynamic>.from(item);
        final banner = _resolveMedia(m['PR_BANNER']);
        if (banner.isNotEmpty) {
          currentEditions.add(
            SidebarEditionItem(
              id: (m['PR_PRINT_EDITION_ID'] ?? '').toString().trim(),
              title: (m['PR_TITLE'] ?? 'Current Print Edition').toString().trim(),
              bannerUrl: banner,
            ),
          );
        }
      }
    } else if (rawCurrent is Map) {
      final m = Map<String, dynamic>.from(rawCurrent);
      final banner = _resolveMedia(m['PR_BANNER']);
      if (banner.isNotEmpty) {
        currentEditions.add(
          SidebarEditionItem(
            id: (m['PR_PRINT_EDITION_ID'] ?? '').toString().trim(),
            title: (m['PR_TITLE'] ?? 'Current Print Edition').toString().trim(),
            bannerUrl: banner,
          ),
        );
      }
    }

    // 2. Right Section Ads (side_a_1_ad, side_a_2_ad - maximum 2)
    final ads = <SidebarAdItem>[];
    for (final key in ['side_a_1_ad', 'side_a_2_ad']) {
      final rawAd = map[key];
      if (rawAd is Map) {
        final m = Map<String, dynamic>.from(rawAd);
        final imgUrl = _resolveMedia(m['PR_IMAGE']);
        if (imgUrl.isNotEmpty) {
          ads.add(
            SidebarAdItem(
              title: (m['PR_TITLE'] ?? 'Advertisement').toString().trim(),
              imageUrl: imgUrl,
              path: (m['PR_AD_PATH'] ?? '').toString().trim(),
            ),
          );
        }
      }
    }

    // 3. Old Print Editions
    final oldEditions = <SidebarEditionItem>[];
    if (map['old_print_editions'] is List) {
      for (final item in (map['old_print_editions'] as List).whereType()) {
        final m = Map<String, dynamic>.from(item);
        final title = (m['PR_TITLE'] ?? '').toString().trim();
        if (title.isNotEmpty) {
          oldEditions.add(
            SidebarEditionItem(
              id: (m['PR_PRINT_EDITION_ID'] ?? '').toString().trim(),
              title: title,
            ),
          );
        }
      }
    }

    // 4. Archive Years
    final years = <String>[];
    if (map['archive'] is List) {
      for (final yr in map['archive'] as List) {
        final text = yr.toString().trim();
        if (text.isNotEmpty) years.add(text);
      }
    }

    // 5. Categories
    final cats = <SidebarCategoryItem>[];
    if (map['categories'] is List) {
      for (final item in (map['categories'] as List).whereType()) {
        final m = Map<String, dynamic>.from(item);
        final name = (m['PR_NAME'] ?? '').toString().trim();
        final slug = (m['PR_SLUG'] ?? '').toString().trim();
        if (name.isNotEmpty) {
          cats.add(
            SidebarCategoryItem(
              name: name,
              slug: slug,
              postCount: m['post_count'] is int
                  ? m['post_count'] as int
                  : int.tryParse('${m['post_count']}'),
            ),
          );
        }
      }
    }

    // 6. In Stores
    final storeBooks = <SidebarStoreItem>[];
    if (map['in_store'] is List) {
      for (final item in (map['in_store'] as List).whereType()) {
        final m = Map<String, dynamic>.from(item);
        final thumb = _resolveMedia(m['PR_THUMBNAIL']);
        if (thumb.isNotEmpty) {
          storeBooks.add(
            SidebarStoreItem(
              title: (m['PR_TITLE'] ?? '').toString().trim(),
              thumbnailUrl: thumb,
              slug: (m['PR_SLUG'] ?? '').toString().trim(),
            ),
          );
        }
      }
    }

    return SidebarPageData(
      currentPrintEditions: currentEditions.take(2).toList(),
      sideAds: ads.take(2).toList(),
      oldPrintEditions: oldEditions,
      archiveYears: years,
      categories: cats,
      inStoreBooks: storeBooks,
    );
  }
}