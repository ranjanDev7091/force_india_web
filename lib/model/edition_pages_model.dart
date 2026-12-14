

import 'package:force_india_web/core/utils/date_formatter.dart';

import '../core/api/api_endpoints.dart';

// const String _fiMediaBaseUrl = 'https://panel.forceindia.net';
const String _fiMediaBaseUrl = ApiEndpoints.siteBaseUrl;

String _resolveEditionMedia(dynamic raw) {
  final clean = (raw ?? '').toString().trim().replaceAll('\\', '/');
  if (clean.isEmpty || clean.contains('default-image.png')) return '';
  if (clean.startsWith('http://') || clean.startsWith('https://')) {
    return Uri.encodeFull(clean);
  }
  final normalized = clean.startsWith('/') ? clean : '/$clean';
  return Uri.encodeFull('$_fiMediaBaseUrl$normalized');
}

Map<String, dynamic> _unwrapMap(dynamic raw) {
  if (raw is! Map) return const <String, dynamic>{};
  final map = Map<String, dynamic>.from(raw);
  if (map['DATA'] is Map) return _unwrapMap(map['DATA']);
  if (map['data'] is Map) return _unwrapMap(map['data']);
  return map;
}

// =========================================================
// 1. OLD EDITION MODEL (/website-apis/old-edition)
// =========================================================
class OldEditionCoverItem {
  final String id;
  final String title;
  final String bannerUrl;

  const OldEditionCoverItem({
    required this.id,
    required this.title,
    required this.bannerUrl,
  });

  String get href =>
      id.isNotEmpty ? '/archives/archives-post-$id' : '/old-edition';

  factory OldEditionCoverItem.fromMap(Map<String, dynamic> m) {
    return OldEditionCoverItem(
      id: (m['PR_PRINT_EDITION_ID'] ??
          m['PR_EDITION_ID'] ??
          m['PR_ID'] ??
          m['id'] ??
          '')
          .toString()
          .trim(),
      title: (m['PR_TITLE'] ?? m['PR_NAME'] ?? m['title'] ?? '')
          .toString()
          .trim(),
      bannerUrl: _resolveEditionMedia(
        m['PR_BANNER'] ??
            m['PR_IMAGE'] ??
            m['PR_THUMBNAIL'] ??
            m['PR_COVER'] ??
            m['PR_COVER_IMAGE'] ??
            m['banner'] ??
            m['image'],
      ),
    );
  }

  static List<OldEditionCoverItem> listFromApi(dynamic rawData) {
    List<dynamic>? rawList;

    if (rawData is List) {
      rawList = rawData;
    } else if (rawData is Map) {
      final map = _unwrapMap(rawData);

      for (final key in [
        'old_print_editions',
        'print_editions',
        'old_editions',
        'editions',
        'archives',
        'posts',
        'DATA',
        'data',
      ]) {
        if (map[key] is List) {
          rawList = map[key] as List;
          break;
        }
      }

      // Fallback: agar backend kisi aur key naam se list bhej raha ho
      if (rawList == null) {
        for (final val in map.values) {
          if (val is List && val.any((e) => e is Map)) {
            rawList = val;
            break;
          }
        }
      }
    }

    if (rawList == null) return const <OldEditionCoverItem>[];

    return rawList
        .whereType()
        .map((e) => OldEditionCoverItem.fromMap(Map<String, dynamic>.from(e)))
        .where((item) => item.title.isNotEmpty || item.bannerUrl.isNotEmpty)
        .toList();
  }
}

// =========================================================
// 2. ARCHIVE POSTS MODEL (/website-apis/archive-posts)
// =========================================================
class EditionPostItem {
  final String title;
  final String description;
  final String slug;
  final String thumbnailUrl;
  final String author;
  final String formattedDate;
  final String sectionName;

  const EditionPostItem({
    required this.title,
    required this.description,
    required this.slug,
    required this.thumbnailUrl,
    required this.author,
    required this.formattedDate,
    required this.sectionName,
  });

  String get href => slug.isNotEmpty ? '/blog/$slug' : '/';

  static String _extractCategoryName(Map<String, dynamic> m, String fallback) {
    for (final key in [
      'PR_CATEGORY_NAME',
      'PR_POST_TYPE',
      'PR_SECTION_NAME',
      'PR_TYPE',
      'category_name',
    ]) {
      final val = (m[key] ?? '').toString().trim();
      if (val.isNotEmpty) return val;
    }

    for (final nestedKey in ['PR_CATEGORY', 'category', 'PR_POST_CATEGORY']) {
      final nested = m[nestedKey];
      if (nested is Map) {
        final name = (nested['PR_NAME'] ??
            nested['PR_CATEGORY_NAME'] ??
            nested['name'] ??
            '')
            .toString()
            .trim();
        if (name.isNotEmpty) return name;
      } else if (nested is String && nested.trim().isNotEmpty) {
        return nested.trim();
      }
    }

    return fallback;
  }

  factory EditionPostItem.fromMap(
      Map<String, dynamic> m, {
        String fallbackSection = '',
      }) {
    String rawAuthor = '';
    for (final key in [
      'PR_POSTED_BY',
      'PR_AUTHOR_NAME',
      'PR_AUTHOR',
      'author_name',
      'author',
    ]) {
      final val = m[key];
      final candidate = val is Map
          ? (val['PR_NAME'] ?? val['name'] ?? '').toString().trim()
          : (val ?? '').toString().trim();
      if (candidate.isNotEmpty && candidate.toLowerCase() != 'null') {
        rawAuthor = candidate;
        break;
      }
    }

    final authorLabel = rawAuthor.isEmpty
        ? 'By Force India'
        : (rawAuthor.toLowerCase().startsWith('by ')
        ? rawAuthor
        : 'By $rawAuthor');

    return EditionPostItem(
      title: (m['PR_TITLE'] ?? m['title'] ?? '').toString().trim(),
      description:
      (m['PR_DESCRIPTION'] ?? m['description'] ?? '').toString().trim(),
      slug: (m['PR_SLUG'] ?? m['slug'] ?? '')
          .toString()
          .trim()
          .replaceFirst(RegExp(r'^/+'), ''),
      thumbnailUrl: _resolveEditionMedia(
        m['PR_THUMBNAIL'] ?? m['PR_IMAGE'] ?? m['thumbnail'] ?? m['image'],
      ),
      author: authorLabel,
      formattedDate: FiDateFormatter.monthYear(
        (m['PR_CREATED_AT'] ?? m['created_at'] ?? '').toString(),
      ),
      sectionName: _extractCategoryName(m, fallbackSection),
    );
  }
}

class EditionPostSection {
  final String title;
  final List<EditionPostItem> items;

  const EditionPostSection({
    required this.title,
    required this.items,
  });

  bool get isBookSection => title.toLowerCase().contains('book');
}

class ArchivePostsData {
  final String editionTitle;
  final List<EditionPostItem> leadPosts;
  final List<EditionPostSection> sections;

  const ArchivePostsData({
    this.editionTitle = '',
    this.leadPosts = const [],
    this.sections = const [],
  });

  bool get isEmpty => leadPosts.isEmpty && sections.isEmpty;

  static String _humanizeKey(String key) {
    return key
        .replaceAll('_', ' ')
        .replaceAll('-', ' ')
        .split(' ')
        .where((w) => w.isNotEmpty)
        .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');
  }

  static ArchivePostsData _parseGroupedMap(
      String editionTitle,
      Map<String, dynamic> sectionMap,
      ) {
    final lead = <EditionPostItem>[];
    final grouped = <EditionPostSection>[];

    const ignoredKeys = {
      'edition',
      'print_edition',
      'current_edition',
      'current_print_edition',
      'STATUS',
      'MESSAGE',
    };

    for (final entry in sectionMap.entries) {
      if (ignoredKeys.contains(entry.key)) continue;
      if (entry.value is! List) continue;

      final label = _humanizeKey(entry.key);
      final parsed = (entry.value as List)
          .whereType()
          .map(
            (e) => EditionPostItem.fromMap(
          Map<String, dynamic>.from(e),
          fallbackSection: label,
        ),
      )
          .where((p) => p.title.isNotEmpty)
          .toList();

      if (parsed.isEmpty) continue;

      final lowerKey = entry.key.toLowerCase();
      if (lowerKey.contains('letter') || lowerKey.contains('editorial')) {
        lead.addAll(parsed);
      } else {
        grouped.add(EditionPostSection(title: label, items: parsed));
      }
    }

    return ArchivePostsData(
      editionTitle: editionTitle,
      leadPosts: lead,
      sections: grouped,
    );
  }

  factory ArchivePostsData.fromApi(dynamic rawData) {
    if (rawData is List) {
      final flat = rawData
          .whereType()
          .map((e) => EditionPostItem.fromMap(Map<String, dynamic>.from(e)))
          .where((p) => p.title.isNotEmpty)
          .toList();
      return _groupFlatPosts('', flat);
    }

    final map = _unwrapMap(rawData);
    if (map.isEmpty) return const ArchivePostsData();

    // 1. Resolve Edition Title
    String editionTitle = '';
    for (final k in [
      'edition',
      'print_edition',
      'current_edition',
      'current_print_edition',
    ]) {
      if (map[k] is Map) {
        final em = Map<String, dynamic>.from(map[k] as Map);
        editionTitle = (em['PR_TITLE'] ?? em['title'] ?? '').toString().trim();
        if (editionTitle.isNotEmpty) break;
      }
    }
    if (editionTitle.isEmpty) {
      editionTitle =
          (map['PR_TITLE'] ?? map['edition_title'] ?? map['title'] ?? '')
              .toString()
              .trim();
    }

    // 2. Check nested grouped Map (e.g., posts: { "Cover Story": [...], "Report": [...] })
    for (final mapKey in [
      'posts',
      'grouped_posts',
      'category_posts',
      'sections',
      'archive_posts',
    ]) {
      if (map[mapKey] is Map) {
        final nested = Map<String, dynamic>.from(map[mapKey] as Map);
        final parsed = _parseGroupedMap(editionTitle, nested);
        if (!parsed.isEmpty) return parsed;
      }
    }

    // 3. Check List of category objects containing nested `posts`
    for (final catKey in ['categories', 'sections', 'groups']) {
      if (map[catKey] is List) {
        final rawCats = (map[catKey] as List).whereType().toList();
        if (rawCats.isNotEmpty && rawCats.first['posts'] is List) {
          final lead = <EditionPostItem>[];
          final grouped = <EditionPostSection>[];
          for (final rawCat in rawCats) {
            final cm = Map<String, dynamic>.from(rawCat);
            final secTitle =
            (cm['PR_NAME'] ?? cm['PR_TITLE'] ?? cm['name'] ?? '')
                .toString()
                .trim();
            final items = (cm['posts'] as List)
                .whereType()
                .map(
                  (e) => EditionPostItem.fromMap(
                Map<String, dynamic>.from(e),
                fallbackSection: secTitle,
              ),
            )
                .where((p) => p.title.isNotEmpty)
                .toList();
            if (items.isEmpty) continue;
            if (secTitle.isEmpty ||
                secTitle.toLowerCase().contains('editorial') ||
                secTitle.toLowerCase().contains('letter')) {
              lead.addAll(items);
            } else {
              grouped.add(EditionPostSection(title: secTitle, items: items));
            }
          }
          if (lead.isNotEmpty || grouped.isNotEmpty) {
            return ArchivePostsData(
              editionTitle: editionTitle,
              leadPosts: lead,
              sections: grouped,
            );
          }
        }
      }
    }

    // 4. Check flat list inside `posts` / `archive_posts` / `edition_posts` / `articles`
    for (final listKey in [
      'posts',
      'archive_posts',
      'edition_posts',
      'articles',
      'blogs',
    ]) {
      if (map[listKey] is List) {
        final flat = (map[listKey] as List)
            .whereType()
            .map((e) => EditionPostItem.fromMap(Map<String, dynamic>.from(e)))
            .where((p) => p.title.isNotEmpty)
            .toList();
        return _groupFlatPosts(editionTitle, flat);
      }
    }

    // 5. Top-level section lists directly inside DATA
    return _parseGroupedMap(editionTitle, map);
  }

  static ArchivePostsData _groupFlatPosts(
      String editionTitle,
      List<EditionPostItem> flat,
      ) {
    final lead = <EditionPostItem>[];
    final bySection = <String, List<EditionPostItem>>{};

    for (final post in flat) {
      final sec = post.sectionName.trim();
      final isLetter = post.title.toLowerCase().startsWith('letter from') ||
          sec.toLowerCase().contains('editorial') ||
          sec.isEmpty;

      if (isLetter && (sec.isEmpty || lead.isEmpty)) {
        lead.add(post);
      } else {
        final key = sec.isNotEmpty ? sec : 'Articles';
        bySection.putIfAbsent(key, () => <EditionPostItem>[]).add(post);
      }
    }

    final sections = bySection.entries
        .map((e) => EditionPostSection(title: e.key, items: e.value))
        .toList();

    return ArchivePostsData(
      editionTitle: editionTitle,
      leadPosts: lead,
      sections: sections,
    );
  }
}